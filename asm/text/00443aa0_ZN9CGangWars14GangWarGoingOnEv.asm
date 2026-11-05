.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CGangWars5StateE:byte
extern _ZN9CGangWars6State2E:byte
public _ZN9CGangWars14GangWarGoingOnEv
public loc_443ab5
.text segment byte public use32 'CODE'
_ZN9CGangWars14GangWarGoingOnEv:
mov eax, dword ptr ds:[_ZN9CGangWars5StateE]
test eax, eax
jne short loc_443ab5
mov eax, dword ptr ds:[_ZN9CGangWars6State2E]
test eax, eax
jne short loc_443ab5
xor eax, eax
ret
loc_443ab5:
mov eax, 1
ret
db 090h,090h,090h,090h,090h
.text ends
end
