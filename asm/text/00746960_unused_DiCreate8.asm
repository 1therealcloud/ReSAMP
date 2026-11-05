.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DirectInput8Create:near
extern IID_DirectInput8A:byte
extern __imp__GetModuleHandleA@4:byte
extern unk_c17054:byte
public unused_DiCreate8
public loc_74698e
public loc_746990
.text segment byte public use32 'CODE'
unused_DiCreate8:
mov eax, dword ptr ds:[unk_c17054]
mov ecx, dword ptr [eax + 018h]
add eax, 018h
test ecx, ecx
jne short loc_74698e
push 0
push eax
push offset IID_DirectInput8A
push 0800h
push 0
call dword ptr ds:[__imp__GetModuleHandleA@4]
push eax
call near ptr DirectInput8Create
test eax, eax
jl short loc_746990
loc_74698e:
xor eax, eax
loc_746990:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
