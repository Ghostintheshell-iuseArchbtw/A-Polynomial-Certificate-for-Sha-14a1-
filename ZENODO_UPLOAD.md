# Zenodo Upload Instructions

## Step 1: Create GitHub repository (recommended)
1. Go to https://github.com/new
2. Repository name: `sha-certificate-14a1` (or your choice)
3. Make it Public
4. Do NOT initialize with README (we already have one)
5. Copy the push commands, then run:
   ```bash
   git remote add origin https://github.com/YOURNAME/sha-certificate-14a1.git
   git branch -M main
   git push -u origin main
   ```

## Step 2: Enable Zenodo-GitHub integration
1. Go to https://zenodo.org/account/settings/github/
2. Log in with your Zenodo account (or create one)
3. Find `sha-certificate-14a1` in the repository list
4. Flip the switch to ON (green)

## Step 3: Create a GitHub Release
1. Go to your repo on GitHub → Releases → "Create a new release"
2. Tag version: `v1.0.0`
3. Release title: "Sha Certificate for 14a1 — v1.0"
4. Paste the content from `.github/RELEASE_TEMPLATE.md`
5. Click "Publish release"

## Step 4: Zenodo automatically creates the record
- Within minutes, Zenodo will:
  - Archive a zip of your repository
  - Assign a DOI (e.g., 10.5281/zenodo.XXXXXXX)
  - Create a record page

## Step 5: Update your files with the real DOI
1. Copy the DOI from the Zenodo record page
2. Edit `CITATION.cff` and `.zenodo.json` to insert the real DOI
3. Edit `README.md` to replace "TBD — assigned on upload" with the real DOI
4. Commit and push:
   ```bash
   git add README.md CITATION.cff .zenodo.json
   git commit -m "Add Zenodo DOI"
   git push
   ```
5. Create a new release `v1.0.1` to archive the updated files

## Done!
Your machine-checked Sha certificate is now citable with a DOI.
