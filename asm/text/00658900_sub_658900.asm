.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventRevived__ctor:near
extern _CEvent_85B030__destructor:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:near
extern _eh_handler_658900:near
extern g_InterestingEvents:byte
public sub_658900
public loc_658974
.text segment byte public use32 'CODE'
sub_658900:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_658900
push eax
mov dword ptr fs:[0], esp
mov eax, dword ptr [ecx + 0Ch]
sub esp, 0Ch
push esi
mov esi, dword ptr [eax]
test esi, esi
je short loc_658974
mov byte ptr [eax + 5], 1
mov eax, dword ptr [esi + 046Ch]
test ah, ah
js short loc_658974
push esi
push 0Bh
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
lea ecx, [esp + 4]
call near ptr CEventRevived__ctor
mov esi, dword ptr [esi + 047Ch]
push 0
lea eax, [esp + 8]
push eax
lea ecx, [esi + 068h]
mov dword ptr [esp + 020h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 4]
mov dword ptr [esp + 018h], 0FFFFFFFFh
call near ptr _CEvent_85B030__destructor
loc_658974:
mov ecx, dword ptr [esp + 010h]
pop esi
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
