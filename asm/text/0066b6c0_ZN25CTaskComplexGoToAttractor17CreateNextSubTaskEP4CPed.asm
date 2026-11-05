.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z22GetPedAttractorManagerv:near
extern _ZN20CPedAttractorManager16BroadcastArrivalEP4CPedP13CPedAttractor:near
extern _ZNK13CPedAttractor14GetHeadOfQueueEv:near
public _ZN25CTaskComplexGoToAttractor17CreateNextSubTaskEP4CPed
public loc_66b6fb
.text segment byte public use32 'CODE'
_ZN25CTaskComplexGoToAttractor17CreateNextSubTaskEP4CPed:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0Ch]
push eax
push esi
call near ptr _Z22GetPedAttractorManagerv
mov ecx, eax
call near ptr _ZN20CPedAttractorManager16BroadcastArrivalEP4CPedP13CPedAttractor
test dword ptr [esi + 0474h], 0200000h
je short loc_66b6fb
mov ecx, dword ptr [edi + 0Ch]
call near ptr _ZNK13CPedAttractor14GetHeadOfQueueEv
cmp eax, esi
je short loc_66b6fb
and dword ptr [esi + 0474h], 0FFDFFFFFh
loc_66b6fb:
pop edi
xor eax, eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
