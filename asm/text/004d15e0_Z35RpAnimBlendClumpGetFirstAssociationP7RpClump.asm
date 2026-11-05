.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?RpAnimBlendClumpIsInitialized:near
extern dwClumpAnimExtOffset:byte
public _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump
public loc_4d1606
.text segment byte public use32 'CODE'
_Z35RpAnimBlendClumpGetFirstAssociationP7RpClump:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[dwClumpAnimExtOffset]
push esi
mov esi, dword ptr [ecx + eax*1]
push eax
call near ptr ?RpAnimBlendClumpIsInitialized
add esp, 4
test al, al
je short loc_4d1606
mov eax, dword ptr [esi]
test eax, eax
je short loc_4d1606
add eax, -4
pop esi
ret
loc_4d1606:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
