.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern __ftol2:near
extern aDDDFFFFDDDDFD:byte
extern nullsub_13:near
extern nullsub_14:near
extern sscanf:near
extern unk_858b48:byte
public _ZN11CFileLoader15LoadPedPathNodeEPKcii
public loc_5b4319
.text segment byte public use32 'CODE'
_ZN11CFileLoader15LoadPedPathNodeEPKcii:
sub esp, 034h
push ebx
push esi
lea eax, [esp + 8]
push eax
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 034h]
push edx
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 044h]
push ecx
lea edx, [esp + 04Ch]
push edx
lea eax, [esp + 02Ch]
push eax
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 03Ch]
push edx
lea eax, [esp + 044h]
push eax
lea ecx, [esp + 038h]
push ecx
mov ecx, dword ptr [esp + 06Ch]
lea edx, [esp + 050h]
push edx
lea eax, [esp + 058h]
push eax
push offset aDDDFFFFDDDDFD
push ecx
mov dword ptr [esp + 048h], 03F800000h
mov dword ptr [esp + 044h], 0
call near ptr sscanf
fld dword ptr [esp + 048h]
mov esi, dword ptr [esp + 080h]
fmul dword ptr ds:[unk_858b48]
add esp, 03Ch
cmp esi, -1
push 0
jne near ptr loc_5b4319
mov ebx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 0Ch]
mov eax, ebx
shr eax, 0Bh
push edx
and eax, 0FFFFFF01h
push eax
call near ptr __ftol2
fld dword ptr [esp + 024h]
mov ecx, ebx
shr ecx, 2
and ecx, 0FFFFFF01h
and ebx, 0FFFFFF01h
push eax
mov eax, dword ptr [esp + 020h]
test eax, eax
mov eax, dword ptr [esp + 024h]
setne dl
push ecx
push ebx
push edx
push eax
call near ptr __ftol2
movsx ecx, ax
mov dword ptr [esp + 064h], ecx
sub esp, 0Ch
fild dword ptr [esp + 070h]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 048h]
call near ptr __ftol2
movsx edx, ax
mov dword ptr [esp + 070h], edx
fild dword ptr [esp + 070h]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 04Ch]
call near ptr __ftol2
mov ecx, dword ptr [esp + 050h]
mov edx, dword ptr [esp + 054h]
movsx eax, ax
mov dword ptr [esp + 070h], eax
mov eax, dword ptr [esp + 074h]
fild dword ptr [esp + 070h]
fstp dword ptr [esp]
push ecx
push edx
push eax
mov ecx, offset ThePaths
call near ptr nullsub_14
pop esi
pop ebx
add esp, 034h
ret
loc_5b4319:
mov ebx, dword ptr [esp + 0Ch]
test ebx, ebx
setne cl
push ecx
call near ptr __ftol2
fld dword ptr [esp + 020h]
push eax
mov eax, dword ptr [esp + 01Ch]
test eax, eax
mov eax, dword ptr [esp + 020h]
setne dl
push edx
push eax
call near ptr __ftol2
fld dword ptr [esp + 030h]
push eax
call near ptr __ftol2
fld dword ptr [esp + 038h]
push eax
call near ptr __ftol2
mov ecx, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 044h]
push eax
mov eax, dword ptr [esp + 068h]
push ecx
push edx
push eax
push esi
mov ecx, offset ThePaths
call near ptr nullsub_13
pop esi
pop ebx
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
