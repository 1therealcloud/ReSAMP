.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z8_rwerroriz:near
extern unk_c925a4:byte
public _WorldCameraSync
public loc_750541
public loc_750553
public loc_7505df
public loc_7505ed
public loc_750601
public loc_750610
public loc_75061e
public loc_75065d
public loc_75065f
public loc_75066b
public loc_750675
public loc_750679
public loc_750686
public loc_750693
public loc_750696
public loc_7506a5
public loc_7506bf
public loc_7506cb
public loc_7506ff
.text segment byte public use32 'CODE'
_WorldCameraSync:
mov eax, dword ptr ds:[unk_c925a4]
sub esp, 0144h
push esi
push edi
mov edi, dword ptr [esp + 0150h]
push edi
lea esi, [eax + edi*1]
call dword ptr [esi + 018h]
add esp, 4
test eax, eax
je near ptr loc_7506ff
mov esi, dword ptr [esi + 0Ch]
push ebx
xor ebx, ebx
mov dword ptr [esp + 01Ch], esi
cmp esi, ebx
je near ptr loc_7506bf
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c925a4]
push ebp
mov dword ptr [esp + 010h], ebx
mov edx, dword ptr [ecx + 0A0h]
mov ecx, dword ptr [edi + 4]
push ecx
mov dword ptr [esp + 030h], edx
lea ebp, [eax + edi*1]
call near ptr _Z13RwFrameGetLTMP7RwFrame
add eax, 030h
add esp, 4
mov edx, dword ptr [eax]
mov dword ptr [esp + 03Ch], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 040h], ecx
mov edx, dword ptr [eax + 8]
lea eax, [edi + 0118h]
mov dword ptr [esp + 044h], edx
mov ecx, dword ptr [eax]
mov dword ptr [esp + 030h], ecx
lea ecx, [edi + 010Ch]
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [ecx]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 048h], edx
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 04Ch], eax
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [ecx + 8]
xor edx, edx
cmp eax, 2
mov eax, dword ptr [ebp + 0Ch]
sete dl
mov esi, dword ptr [eax + 01Ch]
mov dword ptr [esp + 050h], ecx
mov dword ptr [esp + 018h], edx
loc_750541:
mov eax, dword ptr [esi]
test eax, eax
jge near ptr loc_75061e
xor edx, edx
lea eax, [edi + 0A5h]
loc_750553:
xor ecx, ecx
mov cl, byte ptr [eax - 1]
lea ecx, [ecx + ecx*2]
fld dword ptr [esi + ecx*4 + 048h]
xor ecx, ecx
mov cl, byte ptr [eax]
lea ecx, [ecx + ecx*2]
fld dword ptr [esi + ecx*4 + 04Ch]
xor ecx, ecx
mov cl, byte ptr [eax + 1]
lea ecx, [ecx + ecx*2]
fld dword ptr [esi + ecx*4 + 050h]
fld dword ptr [eax - 0Dh]
fmul st(0), st(2)
xor ecx, ecx
fld dword ptr [eax - 011h]
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [eax - 9]
fmul st(0), st(2)
faddp st(1), st(0)
fsub dword ptr [eax - 5]
fstp dword ptr [esp + 028h]
mov edi, dword ptr [esp + 028h]
test edi, edi
fstp st(0)
setg cl
fstp st(0)
test ecx, ecx
fstp st(0)
jne short loc_750610
inc edx
add eax, 014h
cmp edx, 6
jl short loc_750553
mov eax, dword ptr [ebp + 4]
mov ecx, dword ptr [esp + 010h]
cmp ecx, eax
jl short loc_750601
lea edi, [eax*4 + 0C8h]
mov eax, dword ptr [ebp]
push 01030507h
push edi
test eax, eax
je short loc_7505df
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [edx + 013Ch]
add esp, 0Ch
jmp short loc_7505ed
loc_7505df:
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0134h]
add esp, 8
loc_7505ed:
test eax, eax
je near ptr loc_7506cb
mov dword ptr [ebp], eax
mov eax, dword ptr [ebp + 4]
add eax, 032h
mov dword ptr [ebp + 4], eax
loc_750601:
mov ecx, dword ptr [ebp]
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + eax*4], esi
inc eax
mov dword ptr [esp + 010h], eax
loc_750610:
mov esi, dword ptr [esp + ebx*4 + 054h]
mov edi, dword ptr [esp + 0158h]
dec ebx
jmp short loc_750696
loc_75061e:
fld dword ptr [esp + eax*1 + 030h]
fsub dword ptr [esi + 010h]
mov ecx, esi
fstp dword ptr [esp + 014h]
fld dword ptr [esp + eax*1 + 048h]
mov edx, dword ptr [esp + 014h]
fsubr dword ptr [esi + 014h]
test edx, edx
fstp dword ptr [esp + 024h]
jge short loc_750686
mov edx, dword ptr [esp + 024h]
test edx, edx
jge short loc_750686
fld dword ptr [esp + eax*1 + 03Ch]
fcomp dword ptr [esi + 4]
fnstsw ax
and eax, 04100h
jne short loc_75065d
mov eax, 1
jmp short loc_75065f
loc_75065d:
xor eax, eax
loc_75065f:
mov edx, dword ptr [esp + 018h]
test edx, edx
je short loc_750675
test eax, eax
jne short loc_750679
loc_75066b:
mov eax, dword ptr [ecx + 8]
inc ebx
mov dword ptr [esp + ebx*4 + 054h], eax
jmp short loc_750693
loc_750675:
test eax, eax
jne short loc_75066b
loc_750679:
mov edx, dword ptr [ecx + 0Ch]
mov esi, dword ptr [esi + 8]
inc ebx
mov dword ptr [esp + ebx*4 + 054h], edx
jmp short loc_750696
loc_750686:
mov eax, dword ptr [esp + 014h]
test eax, eax
jge short loc_750693
mov esi, dword ptr [esi + 8]
jmp short loc_750696
loc_750693:
mov esi, dword ptr [esi + 0Ch]
loc_750696:
test ebx, ebx
jge near ptr loc_750541
mov eax, dword ptr [esp + 010h]
mov dword ptr [ebp + 8], eax
loc_7506a5:
mov edx, dword ptr [esp + 020h]
xor ecx, ecx
cmp dword ptr [edx + 0Ch], 1
sete cl
push ecx
push 0
push 0
call dword ptr [esp + 038h]
add esp, 0Ch
pop ebp
loc_7506bf:
mov eax, edi
pop ebx
pop edi
pop esi
add esp, 0144h
ret
loc_7506cb:
push edi
push 080000013h
mov dword ptr [esp + 020h], 2
call near ptr _Z8_rwerroriz
lea ecx, [esp + 020h]
mov dword ptr [esp + 024h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
mov edx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 0164h]
add esp, 0Ch
mov dword ptr [ebp + 8], edx
jmp short loc_7506a5
loc_7506ff:
pop edi
xor eax, eax
pop esi
add esp, 0144h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
