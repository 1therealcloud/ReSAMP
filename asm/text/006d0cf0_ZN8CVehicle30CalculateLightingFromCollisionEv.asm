.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE:byte
extern fOne:byte
extern unk_858c84:byte
extern unk_858f10:byte
public _ZN8CVehicle30CalculateLightingFromCollisionEv
.text segment byte public use32 'CODE'
_ZN8CVehicle30CalculateLightingFromCollisionEv:
push ecx
mov al, byte ptr [ecx + 0574h]
fld dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE]
mov dl, al
and dl, 0Fh
movzx edx, dl
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
shr al, 4
movzx eax, al
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
fmul dword ptr ds:[unk_858f10]
mov al, byte ptr [ecx + 0575h]
fld dword ptr ds:[fOne]
fsub st(0), st(2)
mov dl, al
and dl, 0Fh
fmulp st(1), st(0)
movzx edx, dl
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
shr al, 4
movzx eax, al
fmul dword ptr ds:[unk_858f10]
fmul st(0), st(2)
faddp st(1), st(0)
fstp st(1)
fld dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov al, byte ptr [ecx + 0576h]
mov dl, al
fmul dword ptr ds:[unk_858f10]
and dl, 0Fh
fld dword ptr ds:[fOne]
movzx edx, dl
fsub st(0), st(2)
shr al, 4
fmulp st(1), st(0)
movzx eax, al
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
fmul dword ptr ds:[unk_858f10]
fmul st(0), st(2)
faddp st(1), st(0)
faddp st(2), st(0)
fstp st(0)
fld dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov al, byte ptr [ecx + 0577h]
mov dl, al
fmul dword ptr ds:[unk_858f10]
and dl, 0Fh
fld dword ptr ds:[fOne]
movzx edx, dl
fsub st(0), st(2)
fmulp st(1), st(0)
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
fmul dword ptr ds:[unk_858f10]
fmul st(0), st(2)
faddp st(1), st(0)
faddp st(2), st(0)
fstp st(0)
fld dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858f10]
fld dword ptr ds:[fOne]
fsub st(0), st(2)
shr al, 4
movzx eax, al
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
fmulp st(1), st(0)
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858f10]
fmul st(0), st(2)
faddp st(1), st(0)
faddp st(2), st(0)
fstp st(0)
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [ecx + 012Ch]
pop ecx
ret
db 090h,090h,090h
.text ends
end
