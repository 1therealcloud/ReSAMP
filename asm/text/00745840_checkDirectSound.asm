.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DSOUND_11:near
extern __imp__CoInitialize@4:byte
public _checkDirectSound
public loc_74586a
public loc_745887
.text segment byte public use32 'CODE'
_checkDirectSound:
sub esp, 064h
push esi
push 0
mov esi, 1
call dword ptr ds:[__imp__CoInitialize@4]
push 0
lea eax, [esp + 8]
push eax
push 0
call near ptr DSOUND_11
test eax, eax
jge short loc_74586a
xor eax, eax
pop esi
add esp, 064h
ret
loc_74586a:
mov eax, dword ptr [esp + 4]
lea edx, [esp + 8]
push edx
mov dword ptr [esp + 0Ch], 060h
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 010h]
test eax, eax
je short loc_745887
xor esi, esi
loc_745887:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov eax, esi
pop esi
add esp, 064h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
