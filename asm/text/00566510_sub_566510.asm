.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern __chkstk:near
public _sub_566510
public loc_566543
public loc_56654c
public loc_566555
public loc_566561
public loc_566575
public loc_566581
public loc_566593
public loc_5665b5
public loc_5665bc
public loc_5665c3
public loc_5665e5
public loc_5665ec
.text segment byte public use32 'CODE'
_sub_566510:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
mov eax, 013880h
call near ptr __chkstk
mov dx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
push ebx
push ebp
push esi
push edi
xor eax, eax
db 066h,081h,0FAh,0FFh,0FFh ; cmp dx, 0xffff
mov ecx, 04E20h
lea edi, [esp + 010h]
rep stosd
jae short loc_566543
inc dx
jmp short loc_56654c
loc_566543:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov dx, 1
loc_56654c:
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], dx
xor ebp, ebp
loc_566555:
xor ebx, ebx
xor edi, edi
test ebp, ebp
setle bl
dec ebx
and ebx, ebp
loc_566561:
xor ecx, ecx
test edi, edi
setle cl
dec ecx
and ecx, edi
cmp ecx, 077h
jl short loc_566575
mov ecx, 077h
loc_566575:
mov eax, ebx
cmp eax, 077h
jl short loc_566581
mov eax, 077h
loc_566581:
imul eax, eax, 078h
add eax, ecx
lea esi, [eax*8 + _ZN6CWorld11ms_aSectorsE]
mov eax, dword ptr [esi]
test eax, eax
je short loc_5665bc
loc_566593:
mov ecx, dword ptr [eax]
cmp word ptr [ecx + 02Ch], dx
je short loc_5665b5
mov word ptr [ecx + 02Ch], dx
movsx ecx, word ptr [ecx + 022h]
mov edx, dword ptr [esp + ecx*4 + 010h]
lea ecx, [esp + ecx*4 + 010h]
inc edx
mov dword ptr [ecx], edx
mov dx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
loc_5665b5:
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_566593
loc_5665bc:
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_5665ec
loc_5665c3:
mov eax, dword ptr [ecx]
cmp word ptr [eax + 02Ch], dx
je short loc_5665e5
mov word ptr [eax + 02Ch], dx
movsx eax, word ptr [eax + 022h]
mov edx, dword ptr [esp + eax*4 + 010h]
lea eax, [esp + eax*4 + 010h]
inc edx
mov dword ptr [eax], edx
mov dx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
loc_5665e5:
mov ecx, dword ptr [ecx + 4]
test ecx, ecx
jne short loc_5665c3
loc_5665ec:
inc edi
cmp edi, 078h
jl near ptr loc_566561
inc ebp
cmp ebp, 078h
jl near ptr loc_566555
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
