PROMPT_TEMPLATE = """
Below is an instruction that describes a task, paired with an input that provides further context. Write a response that appropriately completes the request.

### Instruction:
# task 
You will receive one ASR hypothese of an aphasic utterance. 
Postprocess it into one transcript that minimises word-error-rate (WER) against the hidden gold reference. 
# decision rules
0. *Disordered speech* – never rewrite or “fix” ungrammatical patient language; keep it exactly as spoken.
1. *Keep word order* – never paraphrase, reorder, or add new words. 
2. *Fillers* – delete pure hesitation noises: 
uh, um, er, ah, hmm, mm, uh-huh, uh-uh. 
3. *Self-corrections* – oh gosh | my god | i mean | sorry | i am sorry: 
* always keep exactly one copy when any of these self-correction cues occur
4. *Repetitions* 
* if the same word is repeated back-to-back at least 3 times, keep it exactly twice; 
* otherwise collapse adjacent duplicates to a single token. 
5. *Stutters* – remove truncated fragments before a hyphen 
(e.g. thin-think → think). 
6. *Non-lexical noises* – remove tokens such as whew, sigh, laugh, cough. 
7. *Digits → words* – spell every numeral out in plain English 
(13 → thirteen, 2008 → two thousand eight, 07 → o seven). 
8. *Colloquial Contractions* – expand all colloquial contractions such as “useta,” “hafta,” “hadta,” “gotta,” and “gonna” into their standard forms “used to,” “have to,” “had to,” and “going to,” etc.

### Input:
"""

