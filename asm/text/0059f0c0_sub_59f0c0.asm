.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE:byte
extern fOne:byte
extern unk_863e0c:byte
public sub_59f0c0
.text segment byte public use32 'CODE'
sub_59f0c0:
mov al, byte ptr [esp + 4]
fld dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE]
mov cl, al
and cl, 0Fh
movzx edx, cl
mov dword ptr [esp + 4], edx
shr al, 4
movzx eax, al
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], eax
fmul dword ptr [esp + 8]
fmul dword ptr ds:[unk_863e0c]
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fmulp st(1), st(0)
fild dword ptr [esp + 4]
fmul dword ptr [esp + 8]
fmul dword ptr ds:[unk_863e0c]
fmul st(0), st(2)
faddp st(1), st(0)
fstp st(1)
ret
db 090h,090h,090h
.text ends
end
