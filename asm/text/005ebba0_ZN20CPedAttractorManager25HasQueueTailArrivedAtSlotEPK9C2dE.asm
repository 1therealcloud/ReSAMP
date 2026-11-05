.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK13CPedAttractor14GetHeadOfQueueEv:near
extern sub_5eb5b0:near
extern sub_5eb6f0:near
public _ZN20CPedAttractorManager25HasQueueTailArrivedAtSlotEPK9C2dEffectPK7CEntity
public loc_5ebbae
public loc_5ebbb3
public loc_5ebbc6
public loc_5ebbcb
public loc_5ebbce
public loc_5ebbd3
public loc_5ebbd8
public loc_5ebbdd
public loc_5ebbe2
public loc_5ebbe7
public loc_5ebbec
public loc_5ebbf4
public loc_5ebbfa
public loc_5ebbfb
public loc_5ebc0c
public loc_5ebc14
public loc_5ebc1f
public loc_5ebc27
public loc_5ebc5d
public loc_5ebc7e
public loc_5ebc88
.text segment byte public use32 'CODE'
_ZN20CPedAttractorManager25HasQueueTailArrivedAtSlotEPK9C2dEffectPK7CEntity:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_5ebbae
cmp byte ptr [eax + 0Ch], 3
je short loc_5ebbb3
loc_5ebbae:
xor al, al
ret 8
loc_5ebbb3:
movzx edx, byte ptr [eax + 034h]
cmp edx, 9
push ebx
push esi
push edi
db 077h,04Dh ; ja 0x5ebc0c
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x5ebc88]
dd offset loc_5ebc88
loc_5ebbc6:
lea edx, [ecx + 010h]
jmp short loc_5ebbfa
loc_5ebbcb:
push ecx
jmp short loc_5ebbfb
loc_5ebbce:
lea edx, [ecx + 020h]
jmp short loc_5ebbfa
loc_5ebbd3:
lea edx, [ecx + 030h]
jmp short loc_5ebbfa
loc_5ebbd8:
lea edx, [ecx + 040h]
jmp short loc_5ebbfa
loc_5ebbdd:
lea edx, [ecx + 050h]
jmp short loc_5ebbfa
loc_5ebbe2:
lea edx, [ecx + 060h]
jmp short loc_5ebbfa
loc_5ebbe7:
lea edx, [ecx + 070h]
jmp short loc_5ebbfa
loc_5ebbec:
lea edx, [ecx + 080h]
jmp short loc_5ebbfa
loc_5ebbf4:
lea edx, [ecx + 090h]
loc_5ebbfa:
push edx
loc_5ebbfb:
mov edx, dword ptr [esp + 018h]
push edx
push eax
call near ptr sub_5eb6f0
mov esi, eax
test esi, esi
jne short loc_5ebc14
loc_5ebc0c:
pop edi
pop esi
mov al, 1
pop ebx
ret 8
loc_5ebc14:
mov eax, dword ptr [esi + 020h]
test eax, eax
jne short loc_5ebc1f
xor ebx, ebx
jmp short loc_5ebc27
loc_5ebc1f:
mov ebx, dword ptr [esi + 024h]
sub ebx, eax
sar ebx, 2
loc_5ebc27:
mov ecx, esi
call near ptr sub_5eb5b0
mov edi, eax
test edi, edi
je short loc_5ebc0c
mov ecx, esi
call near ptr _ZNK13CPedAttractor14GetHeadOfQueueEv
cmp edi, eax
mov edi, dword ptr [edi + 047Ch]
lea ecx, [edi + 4]
jne short loc_5ebc5d
push 0EBh
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
pop edi
test eax, eax
pop esi
setne al
pop ebx
ret 8
loc_5ebc5d:
push 0EAh
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_5ebc7e
mov ecx, dword ptr [eax + 010h]
dec ebx
cmp ecx, ebx
jne short loc_5ebc7e
pop edi
pop esi
mov eax, 1
pop ebx
ret 8
loc_5ebc7e:
pop edi
pop esi
xor eax, eax
pop ebx
ret 8
mov edi, edi
loc_5ebc88:
dd offset loc_5ebbc6
dd offset loc_5ebbcb
dd offset loc_5ebbce
dd offset loc_5ebbd3
dd offset loc_5ebbd8
dd offset loc_5ebbdd
dd offset loc_5ebbe2
dd offset loc_5ebbe7
dd offset loc_5ebbec
dd offset loc_5ebbf4
.text ends
end
