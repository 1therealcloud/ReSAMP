.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z22GetPedAttractorManagerv:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14CBaseModelInfo11Get2dEffectEi:near
extern __ftol2:near
extern _rand:near
extern sub_5ebb00:near
extern unk_858b14:byte
public sub_533410
public loc_533440
public loc_533478
public loc_533482
public loc_5334c5
.text segment byte public use32 'CODE'
sub_533410:
sub esp, 088h
movsx eax, word ptr [ecx + 022h]
push ebx
push ebp
push edi
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov al, byte ptr [edi + 0Dh]
xor ebx, ebx
xor ebp, ebp
test al, al
mov dword ptr [esp + 0Ch], ecx
mov dword ptr [esp + 010h], ebx
jbe near ptr loc_5334c5
push esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_533440:
push ebp
mov ecx, edi
call near ptr _ZN14CBaseModelInfo11Get2dEffectEi
mov esi, eax
movzx ecx, byte ptr [esi + 0Ch]
cmp ecx, dword ptr [esp + 09Ch]
jne short loc_533482
mov al, byte ptr [esp + 0A0h]
test al, al
je short loc_533478
mov edx, dword ptr [esp + 010h]
push edx
push esi
call near ptr _Z22GetPedAttractorManagerv
mov ecx, eax
call near ptr sub_5ebb00
test al, al
je short loc_533482
loc_533478:
cmp ebx, 020h
jge short loc_533482
mov dword ptr [esp + ebx*4 + 018h], esi
inc ebx
loc_533482:
movzx eax, byte ptr [edi + 0Dh]
inc ebp
cmp ebp, eax
jl short loc_533440
test ebx, ebx
mov dword ptr [esp + 014h], ebx
pop esi
je short loc_5334c5
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 010h]
call near ptr __ftol2
mov eax, dword ptr [esp + eax*4 + 014h]
pop edi
pop ebp
pop ebx
add esp, 088h
ret 8
loc_5334c5:
pop edi
pop ebp
xor eax, eax
pop ebx
add esp, 088h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
