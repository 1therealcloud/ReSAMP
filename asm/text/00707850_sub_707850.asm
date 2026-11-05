.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE:byte
extern __ftol2:near
extern fOne:byte
extern unk_858c24:byte
extern unk_858cb0:byte
extern unk_858cc8:byte
extern unk_858ee8:byte
extern unk_858f10:byte
public sub_707850
public loc_7078d5
.text segment byte public use32 'CODE'
sub_707850:
mov al, byte ptr [esp + 4]
fld dword ptr ds:[fOne]
cmp al, 2
je short loc_7078d5
fsub dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE]
mov al, byte ptr [esp + 8]
mov cl, al
and cl, 0Fh
fmul dword ptr ds:[unk_858cc8]
movzx edx, cl
mov dword ptr [esp + 4], edx
fadd dword ptr ds:[unk_858ee8]
shr al, 4
fld dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE]
movzx eax, al
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], eax
fmul dword ptr ds:[unk_858f10]
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fmulp st(1), st(0)
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858f10]
fmul st(0), st(2)
faddp st(1), st(0)
fmul dword ptr ds:[unk_858cb0]
fadd dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 4]
fstp st(0)
fcom dword ptr [esp + 4]
fnstsw ax
test ah, 5
jnp short loc_7078d5
fstp st(0)
fld dword ptr [esp + 4]
loc_7078d5:
movzx ecx, byte ptr [esp + 0Ch]
mov dword ptr [esp + 4], ecx
fild dword ptr [esp + 4]
fmul st(0), st(1)
call near ptr __ftol2
mov edx, dword ptr [esp + 018h]
mov byte ptr [edx], al
movzx eax, byte ptr [esp + 010h]
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul st(0), st(1)
call near ptr __ftol2
movzx edx, byte ptr [esp + 014h]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 4], edx
mov byte ptr [ecx], al
fild dword ptr [esp + 4]
fmul st(0), st(1)
call near ptr __ftol2
fstp st(0)
mov ecx, dword ptr [esp + 020h]
mov byte ptr [ecx], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
