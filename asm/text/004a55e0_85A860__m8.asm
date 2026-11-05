.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16FxInterpInfo32_c6GetValEPff:near
extern __CIpow:near
extern unk_858b40:byte
public _85A860__m8
public loc_4a55f4
public loc_4a5600
.text segment byte public use32 'CODE'
_85A860__m8:
mov al, byte ptr [ecx + 6]
sub esp, 040h
test al, al
je short loc_4a55f4
mov eax, dword ptr [esp + 048h]
mov dword ptr [esp + 048h], eax
jmp short loc_4a5600
loc_4a55f4:
fld dword ptr [esp + 044h]
fdiv dword ptr [esp + 050h]
fstp dword ptr [esp + 048h]
loc_4a5600:
mov edx, dword ptr [esp + 048h]
push edx
lea eax, [esp + 4]
push eax
add ecx, 8
call near ptr _ZN16FxInterpInfo32_c6GetValEPff
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fld dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858b40]
call near ptr __CIpow
mov eax, dword ptr [esp + 058h]
fld st(0)
fmul dword ptr [eax + 0Ch]
fstp dword ptr [eax + 0Ch]
fld st(0)
fmul dword ptr [eax + 010h]
fstp dword ptr [eax + 010h]
fmul dword ptr [eax + 014h]
fstp dword ptr [eax + 014h]
add esp, 040h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
