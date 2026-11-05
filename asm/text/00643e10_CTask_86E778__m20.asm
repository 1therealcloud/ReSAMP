.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6408d0:near
public CTask_86E778__m20
public loc_643e31
public loc_643e8c
public loc_643e90
public loc_643e93
public loc_643ebe
public loc_643ec5
public loc_643ee4
public loc_643ee9
public loc_643eeb
public loc_643ef7
.text segment byte public use32 'CODE'
CTask_86E778__m20:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
push edi
xor edi, edi
test eax, eax
jne short loc_643e31
mov eax, dword ptr [esp + 0Ch]
push eax
push 0516h
call near ptr sub_6408d0
pop edi
pop esi
ret 4
loc_643e31:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 02CFh
jg short loc_643e93
je short loc_643e8c
cmp eax, 0F4h
je short loc_643ec5
cmp eax, 02C8h
jne near ptr loc_643ef7
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
jne short loc_643e90
mov edx, dword ptr [esi + 014h]
inc edx
mov ecx, edx
cmp ecx, 0Fh
mov dword ptr [esi + 014h], edx
jg short loc_643e90
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
push eax
mov ecx, esi
je short loc_643eeb
push 0F4h
call near ptr sub_6408d0
mov edi, eax
pop edi
pop esi
ret 4
loc_643e8c:
mov eax, dword ptr [esp + 0Ch]
loc_643e90:
push eax
jmp short loc_643ee9
loc_643e93:
sub eax, 0341h
je short loc_643ec5
sub eax, 046h
jne short loc_643ef7
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_643ebe
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0341h
mov ecx, esi
call near ptr sub_6408d0
mov edi, eax
pop edi
pop esi
ret 4
loc_643ebe:
mov edx, dword ptr [esp + 0Ch]
push edx
jmp short loc_643ee9
loc_643ec5:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_643ee4
mov eax, dword ptr [esp + 0Ch]
push eax
push 02C8h
mov ecx, esi
call near ptr sub_6408d0
mov edi, eax
pop edi
pop esi
ret 4
loc_643ee4:
mov ecx, dword ptr [esp + 0Ch]
push ecx
loc_643ee9:
mov ecx, esi
loc_643eeb:
push 0516h
call near ptr sub_6408d0
mov edi, eax
loc_643ef7:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h
.text ends
end
