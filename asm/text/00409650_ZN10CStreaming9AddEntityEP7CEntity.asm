.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming20ms_rwObjectInstancesE:byte
extern _ZN9CLinkListIP7CEntityE6InsertERKS1_:near
extern unk_965500:byte
public _ZN10CStreaming9AddEntityEP7CEntity
public loc_409680
public loc_4096a4
public loc_4096ad
public loc_4096bd
public loc_4096bf
.text segment byte public use32 'CODE'
_ZN10CStreaming9AddEntityEP7CEntity:
mov eax, dword ptr [esp + 4]
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 3
je short loc_4096bd
cmp al, 2
je short loc_4096bd
lea ecx, [esp + 4]
push ecx
mov ecx, offset _ZN10CStreaming20ms_rwObjectInstancesE
call near ptr _ZN9CLinkListIP7CEntityE6InsertERKS1_
test eax, eax
jne short loc_4096bf
mov eax, dword ptr ds:[unk_965500]
cmp eax, offset _ZN10CStreaming20ms_rwObjectInstancesE
je short loc_4096ad
loc_409680:
mov edx, dword ptr [eax]
mov ecx, dword ptr [edx + 01Ch]
test ch, 024h
je short loc_4096a4
mov eax, dword ptr [eax + 4]
cmp eax, offset _ZN10CStreaming20ms_rwObjectInstancesE
jne short loc_409680
lea eax, [esp + 4]
push eax
mov ecx, offset _ZN10CStreaming20ms_rwObjectInstancesE
call near ptr _ZN9CLinkListIP7CEntityE6InsertERKS1_
ret
loc_4096a4:
mov eax, dword ptr [eax]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 020h]
loc_4096ad:
lea eax, [esp + 4]
push eax
mov ecx, offset _ZN10CStreaming20ms_rwObjectInstancesE
call near ptr _ZN9CLinkListIP7CEntityE6InsertERKS1_
ret
loc_4096bd:
xor eax, eax
loc_4096bf:
ret
.text ends
end
