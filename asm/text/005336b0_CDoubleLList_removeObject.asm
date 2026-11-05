.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CPtrNodeDoubleLinkdlEPv:near
public _CDoubleLList_removeObject
public loc_5336c0
public loc_5336cf
public loc_5336d8
public loc_5336e5
public loc_5336f2
public loc_5336fc
.text segment byte public use32 'CODE'
_CDoubleLList_removeObject:
mov edx, dword ptr [ecx]
mov eax, edx
test eax, eax
je short loc_5336fc
push esi
mov esi, dword ptr [esp + 8]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5336c0:
cmp dword ptr [eax], esi
je short loc_5336cf
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_5336c0
pop esi
ret 4
loc_5336cf:
cmp edx, eax
jne short loc_5336d8
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx], edx
loc_5336d8:
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je short loc_5336e5
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
loc_5336e5:
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je short loc_5336f2
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
loc_5336f2:
push eax
call near ptr _ZN18CPtrNodeDoubleLinkdlEPv
add esp, 4
pop esi
loc_5336fc:
ret 4
db 090h
.text ends
end
