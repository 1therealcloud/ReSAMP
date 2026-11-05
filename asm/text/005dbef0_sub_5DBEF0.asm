.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CPlantColEntEntry12ReleaseEntryEv:near
extern _ZN9CPlantMgr21m_CloseColEntListHeadE:byte
public _sub_5DBEF0
public loc_5dbf00
public loc_5dbf0b
public loc_5dbf0c
.text segment byte public use32 'CODE'
_sub_5DBEF0:
mov ecx, dword ptr ds:[_ZN9CPlantMgr21m_CloseColEntListHeadE]
test ecx, ecx
je short loc_5dbf0b
mov eax, dword ptr [esp + 4]
mov edi, edi
loc_5dbf00:
cmp dword ptr [ecx], eax
je short loc_5dbf0c
mov ecx, dword ptr [ecx + 0Ch]
test ecx, ecx
jne short loc_5dbf00
loc_5dbf0b:
ret
loc_5dbf0c:
jmp near ptr _ZN17CPlantColEntEntry12ReleaseEntryEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
