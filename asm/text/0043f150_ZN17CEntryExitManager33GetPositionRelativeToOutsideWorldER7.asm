.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CEntryExit33GetPositionRelativeToOutsideWorldER7CVector:near
extern _ZN17CEntryExitManager21ms_entryExitStackPosnE:byte
extern unk_96a71c:byte
public _ZN17CEntryExitManager33GetPositionRelativeToOutsideWorldER7CVector
public loc_43f160
public loc_43f173
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager33GetPositionRelativeToOutsideWorldER7CVector:
mov edx, dword ptr ds:[_ZN17CEntryExitManager21ms_entryExitStackPosnE]
test edx, edx
je short loc_43f173
push esi
mov esi, dword ptr [esp + 8]
nop
loc_43f160:
mov ecx, dword ptr [edx*4 + unk_96a71c]
dec edx
push esi
call near ptr _ZN10CEntryExit33GetPositionRelativeToOutsideWorldER7CVector
test edx, edx
jne short loc_43f160
pop esi
loc_43f173:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
