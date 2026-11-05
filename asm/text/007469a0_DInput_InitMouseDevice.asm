.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DIMouseDataFormat:byte
extern GUID_SysMouse:byte
extern unk_c17054:byte
public DInput_InitMouseDevice
public loc_746a0b
.text segment byte public use32 'CODE'
DInput_InitMouseDevice:
mov al, byte ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c17054]
neg al
push esi
push 0
sbb eax, eax
add eax, 6
mov esi, eax
mov eax, dword ptr [ecx + 018h]
mov edx, dword ptr [eax]
add ecx, 01Ch
push ecx
push offset GUID_SysMouse
push eax
call dword ptr [edx + 0Ch]
test eax, eax
jl short loc_746a0b
mov eax, dword ptr ds:[unk_c17054]
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax]
push offset DIMouseDataFormat
push eax
call dword ptr [ecx + 02Ch]
test eax, eax
jl short loc_746a0b
mov ecx, dword ptr ds:[unk_c17054]
mov eax, dword ptr [ecx + 01Ch]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [eax]
push esi
push ecx
push eax
call dword ptr [edx + 034h]
test eax, eax
jl short loc_746a0b
mov edx, dword ptr ds:[unk_c17054]
mov eax, dword ptr [edx + 01Ch]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 01Ch]
xor eax, eax
loc_746a0b:
pop esi
ret
db 090h,090h,090h
.text ends
end
