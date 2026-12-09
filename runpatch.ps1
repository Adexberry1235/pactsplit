$c = Get-Content -Path r\pactsplit\pactsplit.gno -Raw
$c = $c.Replace(
'
!(total {
'
, 
'
!(total 
>
 0) {
'
)
$c = $c.Replace(
'
!(amount {
'
, 
'
!(amount 
>
 0) {
'
)
$c = $c.Replace(
'
if idx {
'
, 
'
if idx 
<
 0 || idx 
>
 1000 {
'
)
$c = $c.Replace(
'
!(p.Balance {
'
, 
'
!(p.Balance 
<
 p.Milestones[idx].Amount) {
'
)
Set-Content -Path r\pactsplit\pactsplit.gno -Value $c -NoNewline
