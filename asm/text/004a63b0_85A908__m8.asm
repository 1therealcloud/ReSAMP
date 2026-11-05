.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _ZN19FxInterpInfoFloat_c6GetValEPff:near
public _85A908__m8
public loc_4a63c4
public loc_4a63d0
.text segment byte public use32 'CODE'
_85A908__m8:
mov al, byte ptr [ecx + 6]
sub esp, 040h
test al, al
je short loc_4a63c4
mov eax, dword ptr [esp + 048h]
mov dword ptr [esp + 048h], eax
jmp short loc_4a63d0
loc_4a63c4:
fld dword ptr [esp + 044h]
fdiv dword ptr [esp + 050h]
fstp dword ptr [esp + 048h]
loc_4a63d0:
mov edx, dword ptr [esp + 048h]
push edx
lea eax, [esp + 4]
push eax
add ecx, 8
call near ptr _ZN19FxInterpInfoFloat_c6GetValEPff
mov eax, dword ptr [esp + 058h]
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
mov dword ptr [eax + 038h], edx
mov edx, dword ptr [esp + 4]
lea ecx, [eax + 038h]
mov dword ptr [eax + 03Ch], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 040h], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 048h], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 04Ch], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + 050h], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax + 058h], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 05Ch], edx
mov edx, dword ptr [esp + 020h]
push ecx
mov byte ptr [eax + 078h], 1
mov dword ptr [eax + 060h], edx
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
add esp, 044h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
