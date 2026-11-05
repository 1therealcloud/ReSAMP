.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
public _ZN4CPed29GetEntityThatThisPedIsHoldingEv
public loc_5e0325
public loc_5e0331
public loc_5e034e
.text segment byte public use32 'CODE'
_ZN4CPed29GetEntityThatThisPedIsHoldingEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 047Ch]
push edi
push 0133h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_5e0325
mov eax, dword ptr [esi + 047Ch]
push 0134h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_5e0325
mov eax, dword ptr [esi + 047Ch]
push 0135h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
loc_5e0325:
xor edi, edi
test eax, eax
je short loc_5e0331
mov eax, dword ptr [eax + 8]
pop edi
pop esi
ret
loc_5e0331:
mov esi, dword ptr [esi + 047Ch]
push 0136h
lea ecx, [esi + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_5e034e
mov eax, dword ptr [eax + 0Ch]
pop edi
pop esi
ret
loc_5e034e:
mov eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
