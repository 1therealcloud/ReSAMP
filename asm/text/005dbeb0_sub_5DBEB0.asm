.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPlantMgr21m_CloseColEntListHeadE:byte
extern sub_5db7d0:near
extern unk_c03998:byte
public _sub_5DBEB0
public loc_5dbec5
public loc_5dbed0
public loc_5dbeeb
public loc_5dbeee
.text segment byte public use32 'CODE'
_sub_5DBEB0:
mov al, byte ptr [esp + 8]
test al, al
mov ecx, dword ptr [esp + 4]
je short loc_5dbed0
mov eax, dword ptr ds:[_ZN9CPlantMgr21m_CloseColEntListHeadE]
test eax, eax
je short loc_5dbed0
loc_5dbec5:
cmp dword ptr [eax], ecx
je short loc_5dbeee
mov eax, dword ptr [eax + 0Ch]
test eax, eax
jne short loc_5dbec5
loc_5dbed0:
push esi
mov esi, dword ptr ds:[unk_c03998]
test esi, esi
je short loc_5dbeeb
push ecx
mov ecx, esi
call near ptr sub_5db7d0
test eax, eax
je short loc_5dbeeb
mov eax, esi
pop esi
ret
loc_5dbeeb:
xor eax, eax
pop esi
loc_5dbeee:
ret
db 090h
.text ends
end
