.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CStreamedScripts12ReInitialiseEv
public loc_4706a8
.text segment byte public use32 'CODE'
_ZN16CStreamedScripts12ReInitialiseEv:
lea eax, [ecx + 4]
mov ecx, 052h
loc_4706a8:
mov byte ptr [eax], 0
add eax, 020h
dec ecx
jne short loc_4706a8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
