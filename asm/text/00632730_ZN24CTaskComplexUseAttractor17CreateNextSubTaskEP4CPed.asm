.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z22GetPedAttractorManagerv:near
extern __ftol2:near
extern _rand:near
extern sub_5ec980:near
extern unk_858b14:byte
extern unk_859b60:byte
public _ZN24CTaskComplexUseAttractor17CreateNextSubTaskEP4CPed
public loc_632763
public loc_63276e
public loc_6327a5
.text segment byte public use32 'CODE'
_ZN24CTaskComplexUseAttractor17CreateNextSubTaskEP4CPed:
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 0Ch]
mov eax, dword ptr [ecx]
call dword ptr [eax]
test eax, eax
mov esi, dword ptr [esp + 0Ch]
je short loc_63276e
cmp eax, 3
jne short loc_6327a5
xor eax, eax
mov ax, word ptr [esi + 0756h]
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jbe short loc_632763
add eax, -0Ah
mov word ptr [esi + 0756h], ax
jmp short loc_6327a5
loc_632763:
mov word ptr [esi + 0756h], 0
jmp short loc_6327a5
loc_63276e:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859b60]
call near ptr __ftol2
mov edx, 014h
lea ecx, [eax + eax*4]
shl ecx, 2
sub edx, ecx
add word ptr [esi + 0756h], dx
loc_6327a5:
mov eax, dword ptr [edi + 0Ch]
push eax
push esi
call near ptr _Z22GetPedAttractorManagerv
mov ecx, eax
call near ptr sub_5ec980
pop edi
xor eax, eax
pop esi
ret 4
db 090h,090h,090h
.text ends
end
