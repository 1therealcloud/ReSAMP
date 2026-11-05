.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern IID_IWMHeaderInfo3:byte
extern IID_IWMProfile:byte
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZdlPv:near
extern _Znwj:near
extern __imp__CoInitialize@4:byte
extern _div64:near
extern _wmvcoreLoaded:byte
extern aDuration:byte
extern sub_502990:near
public CAEWMADecoder__init
public loc_502cf8
public loc_502e9f
public loc_502ea8
public loc_502ec0
public loc_502eca
public loc_502ed0
public loc_502ed1
.text segment byte public use32 'CODE'
CAEWMADecoder__init:
sub esp, 030h
push ebp
push edi
push 0
mov edi, ecx
mov byte ptr [esp + 0Fh], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 024h], 2
mov dword ptr [esp + 030h], 4
call dword ptr ds:[__imp__CoInitialize@4]
mov eax, dword ptr ds:[_wmvcoreLoaded]
test eax, eax
je near ptr loc_502ed1
push esi
lea esi, [edi + 020030h]
push esi
push 0
push 0
call eax
test eax, eax
jl near ptr loc_502ed0
mov edx, dword ptr [edi + 4]
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 05Ch]
test eax, eax
mov eax, dword ptr [esi]
jl near ptr loc_502ec0
mov ecx, dword ptr [eax]
lea edx, [esp + 014h]
push edx
push offset IID_IWMProfile
push eax
call dword ptr [ecx]
test eax, eax
jl near ptr loc_502ed0
mov eax, dword ptr [esp + 014h]
push eax
mov ecx, edi
call near ptr sub_502990
mov ebp, eax
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_502cf8
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_502cf8:
test ebp, ebp
mov dword ptr [esp + 014h], 0
jl near ptr loc_502ed0
mov eax, dword ptr [esi]
mov edx, dword ptr [eax]
lea ecx, [esp + 024h]
push ecx
lea ebp, [edi + 020024h]
push ebp
push 1
push eax
call dword ptr [edx + 020h]
mov eax, dword ptr [esi]
mov edx, dword ptr [eax]
xor ecx, ecx
mov cx, word ptr [ebp]
push 0
push ecx
push eax
call dword ptr [edx + 028h]
mov eax, dword ptr [esi]
mov edx, dword ptr [eax]
push 0
push 0
push 0
push 0
push eax
call dword ptr [edx + 014h]
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax]
lea edx, [esp + 028h]
push edx
xor edx, edx
mov dx, word ptr [ebp]
push edx
push eax
call dword ptr [ecx + 04Ch]
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax]
lea edx, [esp + 01Ch]
push edx
mov edx, dword ptr [esp + 02Ch]
push edx
push eax
call dword ptr [ecx + 03Ch]
test eax, eax
jl near ptr loc_502ea8
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax]
lea edx, [esp + 020h]
push edx
push 0
push eax
call dword ptr [ecx + 010h]
mov eax, dword ptr [esp + 020h]
push 0
push eax
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
lea edx, [esp + 020h]
mov ebp, eax
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax]
push edx
push ebp
push eax
call dword ptr [ecx + 010h]
mov eax, dword ptr [ebp + 044h]
test eax, eax
je near ptr loc_502e9f
cmp word ptr [eax + 2], 2
jne near ptr loc_502e9f
cmp word ptr [eax + 0Eh], 010h
jne near ptr loc_502e9f
mov eax, dword ptr [eax + 4]
mov esi, dword ptr [esi]
lea edx, [esp + 018h]
push edx
push offset IID_IWMHeaderInfo3
mov dword ptr [edi + 020028h], eax
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
test eax, eax
jl near ptr loc_502e9f
mov eax, dword ptr [esp + 018h]
lea edx, [esp + 010h]
push edx
push 0
push 0
push offset aDuration
push 0
mov dword ptr [esp + 040h], 8
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 048h]
movzx eax, word ptr [esp + 010h]
shl eax, 1
push eax
call near ptr _Znwj
add esp, 4
lea edx, [esp + 010h]
push edx
mov esi, eax
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax]
push esi
push 0
push offset aDuration
push 0
push eax
call dword ptr [ecx + 048h]
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [eax]
lea edx, [esp + 02Ch]
push edx
lea edx, [esp + 038h]
push edx
push 0
lea edx, [esp + 03Ch]
push edx
lea edx, [esp + 020h]
push edx
xor edx, edx
mov dx, word ptr [esi]
push 0
push edx
push 0
push eax
call dword ptr [ecx + 04Ch]
mov eax, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 034h]
push 0
push 02710h
push eax
push ecx
call near ptr _div64
push esi
mov dword ptr [edi + 02002Ch], eax
call near ptr _ZdlPv
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [eax]
add esp, 4
push eax
call dword ptr [edx + 8]
mov eax, dword ptr [edi]
mov ecx, edi
mov byte ptr [edi + 8], 1
call dword ptr [eax + 8]
cmp eax, 01B58h
jl short loc_502e9f
mov byte ptr [esp + 0Fh], 1
loc_502e9f:
push ebp
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_502ea8:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov al, byte ptr [esp + 0Fh]
pop esi
mov byte ptr [edi + 8], al
pop edi
pop ebp
add esp, 030h
ret
loc_502ec0:
test eax, eax
je short loc_502eca
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_502eca:
mov dword ptr [esi], 0
loc_502ed0:
pop esi
loc_502ed1:
mov al, byte ptr [esp + 0Bh]
mov byte ptr [edi + 8], al
pop edi
pop ebp
add esp, 030h
ret
db 090h,090h
.text ends
end
