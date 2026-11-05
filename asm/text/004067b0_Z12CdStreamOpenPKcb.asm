.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CreateFileA@28:byte
extern __imp__SetLastError@4:byte
extern _streamCreateFlags:byte
extern _streamHandles:byte
extern _streamNames:byte
extern unk_8e4014:byte
extern unk_8e4018:byte
extern unk_8e401c:byte
extern unk_8e4020:byte
extern unk_8e4024:byte
extern unk_8e4028:byte
extern unk_8e402c:byte
public _Z12CdStreamOpenPKcb
public loc_4067b4
public loc_40681a
public loc_40681d
public loc_406822
public loc_406827
public loc_40682c
public loc_406831
public loc_406836
public loc_406839
public loc_406875
public loc_406886
.text segment byte public use32 'CODE'
_Z12CdStreamOpenPKcb:
push esi
push edi
xor esi, esi
loc_4067b4:
mov eax, dword ptr [esi*4 + _streamHandles]
test eax, eax
je near ptr loc_406839
mov eax, dword ptr [esi*4 + unk_8e4014]
test eax, eax
je short loc_40681a
mov eax, dword ptr [esi*4 + unk_8e4018]
test eax, eax
je short loc_40681d
mov eax, dword ptr [esi*4 + unk_8e401c]
test eax, eax
je short loc_406822
mov eax, dword ptr [esi*4 + unk_8e4020]
test eax, eax
je short loc_406827
mov eax, dword ptr [esi*4 + unk_8e4024]
test eax, eax
je short loc_40682c
mov eax, dword ptr [esi*4 + unk_8e4028]
test eax, eax
je short loc_406831
mov eax, dword ptr [esi*4 + unk_8e402c]
test eax, eax
je short loc_406836
add esi, 8
cmp esi, 020h
jl short loc_4067b4
jmp short loc_406839
loc_40681a:
inc esi
jmp short loc_406839
loc_40681d:
add esi, 2
jmp short loc_406839
loc_406822:
add esi, 3
jmp short loc_406839
loc_406827:
add esi, 4
jmp short loc_406839
loc_40682c:
add esi, 5
jmp short loc_406839
loc_406831:
add esi, 6
jmp short loc_406839
loc_406836:
add esi, 7
loc_406839:
push 0
call dword ptr ds:[__imp__SetLastError@4]
mov eax, dword ptr ds:[_streamCreateFlags]
mov edi, dword ptr [esp + 0Ch]
push 0
or eax, 010000001h
push eax
push 3
push 0
push 1
push 080000000h
push edi
call dword ptr ds:[__imp__CreateFileA@28]
cmp eax, -1
mov dword ptr [esi*4 + _streamHandles], eax
jne short loc_406875
pop edi
xor eax, eax
pop esi
ret
loc_406875:
mov ecx, esi
shl ecx, 6
mov edx, ecx
sub edx, edi
mov eax, edi
lea edx, [edx + _streamNames]
loc_406886:
mov cl, byte ptr [eax]
mov byte ptr [eax + edx*1], cl
inc eax
test cl, cl
jne short loc_406886
mov eax, esi
pop edi
shl eax, 018h
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
