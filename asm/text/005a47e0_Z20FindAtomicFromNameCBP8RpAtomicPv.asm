.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16GetFrameNodeNameP7RwFrame:near
extern strcasecmp:near
public _Z20FindAtomicFromNameCBP8RpAtomicPv
public loc_5a4809
.text segment byte public use32 'CODE'
_Z20FindAtomicFromNameCBP8RpAtomicPv:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
push edi
push eax
call near ptr _Z16GetFrameNodeNameP7RwFrame
mov edi, dword ptr [esp + 014h]
push eax
mov eax, dword ptr [edi]
push eax
call near ptr strcasecmp
add esp, 0Ch
test eax, eax
jne short loc_5a4809
mov dword ptr [edi + 4], esi
pop edi
pop esi
ret
loc_5a4809:
pop edi
mov eax, esi
pop esi
ret
db 090h,090h
.text ends
end
