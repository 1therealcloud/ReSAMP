.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPlantMgr21m_CloseColEntListHeadE:byte
public _sub_5DB530
public loc_5db540
public loc_5db54b
public loc_5db54d
.text segment byte public use32 'CODE'
_sub_5DB530:
mov eax, dword ptr ds:[_ZN9CPlantMgr21m_CloseColEntListHeadE]
test eax, eax
je short loc_5db54b
mov ecx, dword ptr [esp + 4]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5db540:
cmp dword ptr [eax], ecx
je short loc_5db54d
mov eax, dword ptr [eax + 0Ch]
test eax, eax
jne short loc_5db540
loc_5db54b:
xor eax, eax
loc_5db54d:
ret
db 090h,090h
.text ends
end
