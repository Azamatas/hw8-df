import glob, os, time
import pandas as pd

files = sorted(glob.glob("data/*.parquet"))
for f in files:
    out = f.replace(".parquet", ".csv")
    if os.path.exists(out):
        print(f"skip {out}")
        continue
    t = time.time()
    df = pd.read_parquet(f)
    df.to_csv(out, index=False)
    print(f"{f} -> {out}  rows={len(df)}  {time.time()-t:.1f}s")
