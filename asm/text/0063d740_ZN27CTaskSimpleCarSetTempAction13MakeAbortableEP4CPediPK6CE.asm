.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskSimpleCarDrive13MakeAbortableEP4CPediPK6CEvent:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN27CTaskSimpleCarSetTempAction13MakeAbortableEP4CPediPK6CEvent
public loc_63d77a
.text segment byte public use32 'CODE'
_ZN27CTaskSimpleCarSetTempAction13MakeAbortableEP4CPediPK6CEvent:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 4]
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 0Ch]
push eax
push ecx
push edx
mov ecx, esi
call near ptr _ZN19CTaskSimpleCarDrive13MakeAbortableEP4CPediPK6CEvent
test al, al
je short loc_63d77a
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_63d77a
mov byte ptr [ecx + 03BBh], 0
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 03BCh], edx
loc_63d77a:
pop esi
ret 0Ch
db 090h,090h
.text ends
end
