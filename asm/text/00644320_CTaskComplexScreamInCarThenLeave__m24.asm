.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts18IsPlayerOnAMissionEv:near
extern sub_642510:near
public CTaskComplexScreamInCarThenLeave__m24
public loc_644341
.text segment byte public use32 'CODE'
CTaskComplexScreamInCarThenLeave__m24:
push esi
mov esi, ecx
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
je short loc_644341
mov eax, dword ptr [esp + 8]
push eax
push 02C2h
mov ecx, esi
call near ptr sub_642510
pop esi
ret 4
loc_644341:
mov ecx, dword ptr [esp + 8]
push ecx
push 02C5h
mov ecx, esi
call near ptr sub_642510
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
