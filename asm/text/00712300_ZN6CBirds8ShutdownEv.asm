.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CBirds13NumberOfBirdsE:byte
extern _ZN6CBirds6aBirdsE:byte
extern unk_c6aa87:byte
public _ZN6CBirds8ShutdownEv
public loc_712305
public loc_71230d
.text segment byte public use32 'CODE'
_ZN6CBirds8ShutdownEv:
mov eax, offset _ZN6CBirds6aBirdsE
loc_712305:
cmp byte ptr [eax], 0
je short loc_71230d
mov byte ptr [eax], 0
loc_71230d:
add eax, 044h
cmp eax, offset unk_c6aa87
jl short loc_712305
mov dword ptr ds:[_ZN6CBirds13NumberOfBirdsE], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
