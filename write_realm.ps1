package pactsplit

import (
\t
"
errors
"
\t
"
gno.land/p/demo/bpsplit
"
)

type Split struct {
\tAddress string
\tBPS     int
}

type Milestone struct {
\tTitle    string
\tAmount   int64
\tProof    string
\tApproved bool
\tReleased bool
}

type Pact struct {
\tID         int
\tTitle      string
\tClient     string
\tTotal      int64
\tBalance    int64
\tSplits     []Split
\tMilestones []Milestone
}

var (
\tpacts  = map[int]*Pact{}
\tnextID = 1
)

func CreatePact(title string, client string, total int64, splits []Split) (int, error) {
\tif total 
<
= 0 { return 0, errors.New(
"
bad total
"
) }
\tvar bpsList []int
\tfor _, s := range splits { bpsList = append(bpsList, s.BPS) }
\tif err := bpsplit.Validate(bpsList); err != nil { return 0, err }
\tid := nextID
\tnextID++
\tp := new(Pact)
\tp.ID = id
\tp.Title = title
\tp.Client = client
\tp.Total = total
\tp.Splits = splits
\tpacts[id] = p
\treturn id, nil
}

func AddMilestone(pactID int, title string, amount int64) error {
\tp, ok := pacts[pactID]
\tif !ok { return errors.New(
"
pact not found
"
) }
\tif amount 
<
= 0 { return errors.New(
"
bad amount
"
) }
\tp.Milestones = append(p.Milestones, Milestone{Title: title, Amount: amount})
\treturn nil
}

func FundPact(pactID int, amount int64) error {
\tp, ok := pacts[pactID]
\tif !ok { return errors.New(
"
pact not found
"
) }
\tif amount 
<
= 0 { return errors.New(
"
bad amount
"
) }
\tp.Balance += amount
\treturn nil
}

func SubmitProof(pactID int, idx int, proof string) error {
\tp, ok := pacts[pactID]
\tif !ok { return errors.New(
"
pact not found
"
) }
\tif idx 
<
 0 || idx 
>
= len(p.Milestones) { return errors.New(
"
bad index
"
) }
\tp.Milestones[idx].Proof = proof
\treturn nil
}

func ApproveMilestone(pactID int, idx int) error {
\tp, ok := pacts[pactID]
\tif !ok { return errors.New(
"
pact not found
"
) }
\tif idx 
<
 0 || idx 
>
= len(p.Milestones) { return errors.New(
"
bad index
"
) }
\tif p.Milestones[idx].Proof == 
"
"
 { return errors.New(
"
no proof
"
) }
\tp.Milestones[idx].Approved = true
\treturn nil
}

func ReleaseMilestone(pactID int, idx int) error {
\tp, ok := pacts[pactID]
\tif !ok { return errors.New(
"
pact not found
"
) }
\tif idx 
<
 0 || idx 
>
= len(p.Milestones) { return errors.New(
"
bad index
"
) }
\tif !p.Milestones[idx].Approved { return errors.New(
"
not approved
"
) }
\tif p.Balance 
<
 p.Milestones[idx].Amount { return errors.New(
"
low balance
"
) }
\tp.Balance -= p.Milestones[idx].Amount
\tp.Milestones[idx].Released = true
\treturn nil
}

func GetPactBalance(pactID int) (int64, error) {
\tp, ok := pacts[pactID]
\tif !ok { return 0, errors.New(
"
pact not found
"
) }
\treturn p.Balance, nil
}
Set-Content -Path r\pactsplit\pactsplit.gno -Value ($f -join [Environment]::NewLine) -NoNewline
