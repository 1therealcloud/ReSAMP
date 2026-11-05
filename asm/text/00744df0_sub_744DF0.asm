.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__RegCloseKey@4:byte
extern __imp__RegCreateKeyExA@36:byte
extern __imp__RegOpenKeyExA@20:byte
extern aGtaSanAndreas:byte
extern aRockstarNorthLt:byte
extern aSoftware:byte
public _sub_744DF0
public loc_744e74
public loc_744e85
public loc_744e90
.text segment byte public use32 'CODE'
_sub_744DF0:
sub esp, 010h
push esi
lea eax, [esp + 4]
push eax
push 02001Fh
push 0
push offset aSoftware
push 080000001h
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
call dword ptr ds:[__imp__RegOpenKeyExA@20]
test eax, eax
jne short loc_744e74
mov esi, dword ptr ds:[__imp__RegCreateKeyExA@36]
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 0Ch]
push edx
push eax
push 02001Fh
push eax
push eax
push eax
mov eax, dword ptr [esp + 020h]
push offset aRockstarNorthLt
push eax
call esi
test eax, eax
jne short loc_744e74
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 010h]
push edx
push eax
push 02001Fh
push eax
push eax
push eax
mov eax, dword ptr [esp + 024h]
push offset aGtaSanAndreas
push eax
call esi
loc_744e74:
mov eax, dword ptr [esp + 4]
test eax, eax
mov esi, dword ptr ds:[__imp__RegCloseKey@4]
je short loc_744e85
push eax
call esi
loc_744e85:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_744e90
push eax
call esi
loc_744e90:
mov eax, dword ptr [esp + 0Ch]
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
