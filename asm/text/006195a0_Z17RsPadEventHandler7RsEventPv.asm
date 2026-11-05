.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c17074:byte
extern unk_c17078:byte
public _Z17RsPadEventHandler7RsEventPv
public loc_6195af
.text segment byte public use32 'CODE'
_Z17RsPadEventHandler7RsEventPv:
mov eax, dword ptr ds:[unk_c17074]
test eax, eax
je short loc_6195af
jmp dword ptr ds:[unk_c17078]
loc_6195af:
mov eax, 2
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
