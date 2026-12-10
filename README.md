# Study Quiz Generator (Ruby)

Paste your notes into `notes.txt` and get an instant fill-in-the-blank quiz.

## Requirements
- Ruby 3.0+

## Usage
```bash
ruby quiz.rb              # interactive quiz using notes.txt
ruby quiz.rb my_notes.txt # use another file
ruby quiz.rb --show       # print all questions with answers
```

## How it works
For each sentence it picks the longest meaningful word and replaces it with `_____`.

## Ideas to extend
- Multiple-choice mode with distractors from other sentences
- Use an LLM API to write better questions
