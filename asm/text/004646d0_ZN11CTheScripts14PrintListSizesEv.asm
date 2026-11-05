.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts12pIdleScriptsE:byte
extern _ZN11CTheScripts14pActiveScriptsE:byte
public _ZN11CTheScripts14PrintListSizesEv
public loc_4646e0
public loc_4646e6
public loc_4646f0
public loc_4646f6
.text segment byte public use32 'CODE'
_ZN11CTheScripts14PrintListSizesEv:
mov eax, dword ptr ds:[_ZN11CTheScripts14pActiveScriptsE]
test eax, eax
je short loc_4646e6
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4646e0:
mov eax, dword ptr [eax]
test eax, eax
jne short loc_4646e0
loc_4646e6:
mov eax, dword ptr ds:[_ZN11CTheScripts12pIdleScriptsE]
test eax, eax
je short loc_4646f6
nop
loc_4646f0:
mov eax, dword ptr [eax]
test eax, eax
jne short loc_4646f0
loc_4646f6:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
