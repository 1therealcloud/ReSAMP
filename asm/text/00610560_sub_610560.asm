.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern fOne:byte
extern unk_858c58:byte
extern unk_858ca8:byte
extern unk_c0bc60:byte
public sub_610560
public loc_6106ca
.text segment byte public use32 'CODE'
sub_610560:
push ecx
mov eax, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
mov dword ptr ds:[unk_c0bc60], 0
movzx ecx, byte ptr [eax + 0Ah]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858ca8]
fstp dword ptr ds:[unk_c0bc60]
movzx edx, byte ptr [eax]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c58]
fadd dword ptr ds:[unk_c0bc60]
fstp dword ptr ds:[unk_c0bc60]
movzx ecx, byte ptr [eax + 1]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c58]
fadd dword ptr ds:[unk_c0bc60]
fstp dword ptr ds:[unk_c0bc60]
movzx edx, byte ptr [eax + 2]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c58]
fadd dword ptr ds:[unk_c0bc60]
fstp dword ptr ds:[unk_c0bc60]
movzx ecx, byte ptr [eax + 3]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c58]
fadd dword ptr ds:[unk_c0bc60]
fstp dword ptr ds:[unk_c0bc60]
movzx edx, byte ptr [eax + 4]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c58]
fadd dword ptr ds:[unk_c0bc60]
fstp dword ptr ds:[unk_c0bc60]
movzx ecx, byte ptr [eax + 5]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c58]
fadd dword ptr ds:[unk_c0bc60]
fstp dword ptr ds:[unk_c0bc60]
movzx edx, byte ptr [eax + 6]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c58]
fadd dword ptr ds:[unk_c0bc60]
fstp dword ptr ds:[unk_c0bc60]
movzx ecx, byte ptr [eax + 7]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c58]
fadd dword ptr ds:[unk_c0bc60]
fstp dword ptr ds:[unk_c0bc60]
movzx edx, byte ptr [eax + 8]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c58]
fadd dword ptr ds:[unk_c0bc60]
fstp dword ptr ds:[unk_c0bc60]
movzx eax, byte ptr [eax + 9]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c58]
fadd dword ptr ds:[unk_c0bc60]
fst dword ptr ds:[unk_c0bc60]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6106ca
mov dword ptr ds:[unk_c0bc60], 03F800000h
loc_6106ca:
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
