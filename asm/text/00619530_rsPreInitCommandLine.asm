.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _DefaultVideoMode:byte
extern aVms:byte
public _rsPreInitCommandLine
public loc_619551
.text segment byte public use32 'CODE'
_rsPreInitCommandLine:
push esi
push edi
mov esi, eax
mov edi, offset aVms
mov ecx, 5
xor eax, eax
repe cmpsb
pop edi
pop esi
jne short loc_619551
mov dword ptr ds:[_DefaultVideoMode], eax
mov eax, 1
ret
loc_619551:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
