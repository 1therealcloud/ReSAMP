.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetWindowRect@8:byte
extern __imp__SetWindowPos@28:byte
extern unk_c17054:byte
public _psAlwaysOnTop
public loc_7458f7
.text segment byte public use32 'CODE'
_psAlwaysOnTop:
mov eax, dword ptr ds:[unk_c17054]
sub esp, 010h
push esi
mov esi, dword ptr [eax]
lea ecx, [esp + 4]
push ecx
push esi
call dword ptr ds:[__imp__GetWindowRect@8]
mov eax, dword ptr [esp + 018h]
test eax, eax
mov eax, dword ptr [esp + 8]
push 0
je short loc_7458f7
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 8]
sub edx, eax
push edx
mov edx, dword ptr [esp + 014h]
sub edx, ecx
push edx
push eax
push ecx
push -1
push esi
call dword ptr ds:[__imp__SetWindowPos@28]
pop esi
add esp, 010h
ret
loc_7458f7:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
sub ecx, eax
push ecx
mov ecx, dword ptr [esp + 0Ch]
sub edx, ecx
push edx
push eax
push ecx
push -2
push esi
call dword ptr ds:[__imp__SetWindowPos@28]
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
