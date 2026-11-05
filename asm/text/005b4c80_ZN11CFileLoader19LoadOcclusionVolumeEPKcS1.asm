.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10COcclusion6AddOneEfffffffffjb:near
extern aFFFFFFFFFD:byte
extern sscanf:near
extern unk_858b8c:byte
public _ZN11CFileLoader19LoadOcclusionVolumeEPKcS1_
public loc_5b4d00
public loc_5b4d24
.text segment byte public use32 'CODE'
_ZN11CFileLoader19LoadOcclusionVolumeEPKcS1_:
sub esp, 02Ch
push esi
lea eax, [esp + 8]
push eax
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 018h]
push edx
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 030h]
push edx
lea eax, [esp + 038h]
push eax
lea ecx, [esp + 048h]
push ecx
mov ecx, dword ptr [esp + 054h]
lea edx, [esp + 048h]
push edx
lea eax, [esp + 048h]
push eax
push offset aFFFFFFFFFD
push ecx
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 038h], 0
call near ptr sscanf
fld dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858b8c]
mov edx, dword ptr [esp + 068h]
mov eax, edx
add esp, 030h
fadd dword ptr [esp + 02Ch]
mov byte ptr [esp + 4], 0
lea esi, [eax + 1]
fstp dword ptr [esp + 02Ch]
loc_5b4d00:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_5b4d00
sub eax, esi
cmp byte ptr [eax + edx*1 - 7], 069h
pop esi
jne short loc_5b4d24
cmp byte ptr [eax + edx*1 - 6], 06Eh
jne short loc_5b4d24
cmp byte ptr [eax + edx*1 - 5], 074h
jne short loc_5b4d24
db 0C6h,044h,024h,00h,01h ; mov byte ptr [esp], 1
loc_5b4d24:
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
push edx
mov edx, dword ptr [esp + 010h]
push eax
mov eax, dword ptr [esp + 01Ch]
push ecx
mov ecx, dword ptr [esp + 01Ch]
push edx
mov edx, dword ptr [esp + 028h]
push eax
mov eax, dword ptr [esp + 030h]
push ecx
mov ecx, dword ptr [esp + 040h]
push edx
mov edx, dword ptr [esp + 040h]
push eax
mov eax, dword ptr [esp + 040h]
push ecx
push edx
push eax
call near ptr _ZN10COcclusion6AddOneEfffffffffjb
add esp, 058h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
