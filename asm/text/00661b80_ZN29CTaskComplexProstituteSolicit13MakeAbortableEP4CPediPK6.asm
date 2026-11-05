.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN29CTaskComplexProstituteSolicit13MakeAbortableEP4CPediPK6CEvent
public loc_661ba2
.text segment byte public use32 'CODE'
_ZN29CTaskComplexProstituteSolicit13MakeAbortableEP4CPediPK6CEvent:
mov edx, dword ptr [esp + 0Ch]
push esi
push edx
mov edx, dword ptr [esp + 010h]
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edx
mov edx, dword ptr [esp + 010h]
push edx
call dword ptr [eax + 018h]
test al, al
je short loc_661ba2
and byte ptr [esi + 02Dh], 0FEh
loc_661ba2:
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
