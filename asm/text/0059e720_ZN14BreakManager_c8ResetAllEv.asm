.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13BreakObject_c4ExitEv:near
public _ZN14BreakManager_c8ResetAllEv
public loc_59e730
public loc_59e73e
.text segment byte public use32 'CODE'
_ZN14BreakManager_c8ResetAllEv:
push esi
push edi
mov esi, ecx
mov edi, 040h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_59e730:
mov al, byte ptr [esi + 1]
test al, al
je short loc_59e73e
mov ecx, esi
call near ptr _ZN13BreakObject_c4ExitEv
loc_59e73e:
add esi, 020h
dec edi
jne short loc_59e730
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
