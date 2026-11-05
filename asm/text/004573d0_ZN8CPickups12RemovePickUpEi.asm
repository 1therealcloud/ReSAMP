.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CPickup6RemoveEv:near
extern _ZN8CPickups8aPickUpsE:byte
extern unk_9788da:byte
public _ZN8CPickups12RemovePickUpEi
public loc_457401
.text segment byte public use32 'CODE'
_ZN8CPickups12RemovePickUpEi:
mov ecx, dword ptr [esp + 4]
cmp ecx, -1
je short loc_457401
mov eax, ecx
and eax, 0FFFFh
mov edx, eax
shl edx, 5
shr ecx, 010h
cmp cx, word ptr [edx + unk_9788da]
jne short loc_457401
cmp eax, -1
je short loc_457401
lea ecx, [edx + _ZN8CPickups8aPickUpsE]
jmp near ptr _ZN7CPickup6RemoveEv
loc_457401:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
