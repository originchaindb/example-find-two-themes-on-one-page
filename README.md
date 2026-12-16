# Find two themes on one page

**Children's publishing** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3308) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#find-two-themes-on-one-page)

**Can one page connect two ideas?** A teacher needs an illustration that shows both the sea and the moon. Separate pages about each topic won't fit a single slide.

Picture two circles of page numbers. The overlap contains pages that belong in both circles at once.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-find-two-themes-on-one-page.git
cd example-find-two-themes-on-one-page
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | body |
| --- | --- |
| A | moon and ocean |
| B | moon and stars |
| C | boats on the ocean |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.stories` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id
FROM unishop.stories
WHERE body LIKE '%moon%'
ORDER BY id;
```

Make the moon circle first. It contains A and B, including a page about stars.

### 2. Answer the question

```sql
SELECT id, body
FROM unishop.stories
WHERE body LIKE '%moon%'
AND body LIKE '%ocean%';
```

Require ocean on the same row as moon. Page A is the only one left in the overlap.

```json
[
  {
    "id": "A",
    "body": "moon and ocean"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.

## Take it further

Index the sample text in the `body` field with the SDK. Search for **moon** using BM25, then look up each hit by its identifier. Change the words by passing search terms on the command line. A word index and a literal substring test can return different matches. The SQL step demonstrates the exact project rule. This extra command writes the sample word index, so only use it on your practice database.

After the connected sample run, leave the environment variables set and run `python explore.py`.

## Try a change

If a page used sea instead of ocean, how could you include it without dropping the moon requirement?

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
