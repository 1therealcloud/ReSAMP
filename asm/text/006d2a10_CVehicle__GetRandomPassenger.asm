.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern unk_858b14:byte
extern unk_859000:byte
public CVehicle__GetRandomPassenger
public loc_6d2a40
public loc_6d2a50
public loc_6d2a67
.text segment byte public use32 'CODE'
CVehicle__GetRandomPassenger:
push ecx
push esi
push edi
mov esi, ecx
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
xor edx, edx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6d2a40:
lea ecx, [edx + eax*1]
and ecx, 080000007h
jns short loc_6d2a50
dec ecx
or ecx, 0FFFFFFF8h
inc ecx
loc_6d2a50:
mov edi, dword ptr [esi + ecx*4 + 0464h]
test edi, edi
jne short loc_6d2a67
inc edx
cmp edx, 8
jl short loc_6d2a40
pop edi
xor eax, eax
pop esi
pop ecx
ret
loc_6d2a67:
mov eax, dword ptr [esi + ecx*4 + 0464h]
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
