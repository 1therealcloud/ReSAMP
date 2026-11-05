.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CTaskSimpleGetUp9StartAnimEP4CPed:near
extern unk_858f34:byte
public CTaskSimpleGetUp__m1C
public loc_67fa9d
public loc_67fab3
public loc_67faba
public loc_67fad9
public loc_67fae3
.text segment byte public use32 'CODE'
CTaskSimpleGetUp__m1C:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
or dword ptr [edi + 0528h], 8
mov al, byte ptr [esi + 9]
test al, al
je short loc_67fa9d
pop edi
mov al, 1
pop esi
ret 4
loc_67fa9d:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_67fab3
push edi
mov ecx, esi
call near ptr _ZN16CTaskSimpleGetUp9StartAnimEP4CPed
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_67faba
loc_67fab3:
and dword ptr [edi + 0478h], 0FFFFFFF7h
loc_67faba:
mov esi, dword ptr [esi + 0Ch]
test esi, esi
je short loc_67fad9
fld dword ptr [esi + 020h]
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 010h]
fmul dword ptr ds:[unk_858f34]
fcompp
fnstsw ax
test ah, 041h
jne short loc_67fae3
loc_67fad9:
or dword ptr [edi + 0474h], 0100000h
loc_67fae3:
pop edi
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
