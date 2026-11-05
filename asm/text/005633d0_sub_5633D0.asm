.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld23ms_listMovingEntityPtrsE:byte
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern sub_535f00:near
public _sub_5633D0
public loc_5633e0
public loc_563410
public loc_563418
public loc_56341f
public loc_563424
.text segment byte public use32 'CODE'
_sub_5633D0:
push edi
mov edi, dword ptr ds:[_ZN6CWorld23ms_listMovingEntityPtrsE]
test edi, edi
je short loc_563424
push esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5633e0:
mov esi, dword ptr [edi]
mov eax, dword ptr [esi + 01Ch]
test ah, 8
mov edi, dword ptr [edi + 4]
jne short loc_56341f
mov ecx, esi
call near ptr sub_535f00
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_563418
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_563410
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_563418
loc_563410:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_563418:
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRwFrameEv
loc_56341f:
test edi, edi
jne short loc_5633e0
pop esi
loc_563424:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
