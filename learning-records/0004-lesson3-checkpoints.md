# ทำบทที่ 3 ได้แล้ว: checkpoint และเส้นชัย

2026-12-16: ติดปัญหาตายที่ stage 2 แล้วเกิดที่จุด start จากนั้นบอกว่า "ได้แล้ว" (ไม่ได้บอกสาเหตุ)
ถามความหมายของ `if stage.Value ~= #checkpoints:GetChildren() then return end`:
operator ของ Luau (`~=`, `#`) ยังไม่คุ้น ในบทต่อไปควรอธิบายเทียบ JavaScript
