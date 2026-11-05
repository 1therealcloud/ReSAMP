.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___isctype_mt:near
extern ___updatetlocinfo:near
extern __getptd:near
extern unk_8e2f14:byte
public _atol
public loc_82251f
public loc_822523
public loc_82253a
public loc_822544
public loc_82254b
public loc_82255b
public loc_82255f
public loc_822561
public loc_822570
public loc_822573
public loc_822584
public loc_82258d
.text segment byte public use32 'CODE'
_atol:
push esi
push edi
call near ptr __getptd
mov edi, dword ptr [eax + 064h]
cmp edi, dword ptr ds:[unk_8e2f14]
je short loc_82251f
call near ptr ___updatetlocinfo
mov edi, eax
loc_82251f:
mov esi, dword ptr [esp + 0Ch]
loc_822523:
cmp dword ptr [edi + 028h], 1
movzx eax, byte ptr [esi]
jle short loc_82253a
push 8
push eax
push edi
call near ptr ___isctype_mt
add esp, 0Ch
jmp short loc_822544
loc_82253a:
mov ecx, dword ptr [edi + 048h]
movzx eax, byte ptr [ecx + eax*2]
and eax, 8
loc_822544:
test eax, eax
je short loc_82254b
inc esi
jmp short loc_822523
loc_82254b:
movzx ecx, byte ptr [esi]
inc esi
cmp ecx, 02Dh
mov edx, ecx
je short loc_82255b
cmp ecx, 02Bh
jne short loc_82255f
loc_82255b:
movzx ecx, byte ptr [esi]
inc esi
loc_82255f:
xor eax, eax
loc_822561:
cmp ecx, 030h
jl short loc_822570
cmp ecx, 039h
jg short loc_822570
sub ecx, 030h
jmp short loc_822573
loc_822570:
or ecx, 0FFFFFFFFh
loc_822573:
cmp ecx, -1
je short loc_822584
lea eax, [eax + eax*4]
lea eax, [ecx + eax*2]
movzx ecx, byte ptr [esi]
inc esi
jmp short loc_822561
loc_822584:
cmp edx, 02Dh
pop edi
pop esi
jne short loc_82258d
neg eax
loc_82258d:
ret
.text ends
end
