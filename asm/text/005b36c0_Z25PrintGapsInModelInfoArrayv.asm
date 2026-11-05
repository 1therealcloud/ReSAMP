.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_a9b0cc:byte
public _Z25PrintGapsInModelInfoArrayv
public loc_5b36d0
public loc_5b36e3
public loc_5b36ec
public loc_5b36f4
public loc_5b36fd
public loc_5b3706
public loc_5b370f
public loc_5b3719
public loc_5b3722
public loc_5b372c
public loc_5b3735
public loc_5b373f
public loc_5b3748
public loc_5b3752
public loc_5b375b
public loc_5b3765
public loc_5b376e
public loc_5b3778
public loc_5b3781
public loc_5b3794
public loc_5b37a4
public loc_5b37b5
public loc_5b37c8
public loc_5b37db
public loc_5b37ee
public loc_5b3801
public loc_5b3814
public loc_5b3827
public loc_5b383a
public loc_5b3844
.text segment byte public use32 'CODE'
_Z25PrintGapsInModelInfoArrayv:
or eax, 0FFFFFFFFh
mov edx, 2
mov ecx, offset unk_a9b0cc
push esi
mov edi, edi
loc_5b36d0:
cmp eax, -1
mov esi, dword ptr [ecx - 4]
jne near ptr loc_5b3794
test esi, esi
jne short loc_5b36ec
lea eax, [edx - 2]
loc_5b36e3:
cmp eax, -1
jne near ptr loc_5b37a4
loc_5b36ec:
cmp dword ptr [ecx], 0
jne short loc_5b36fd
lea eax, [edx - 1]
loc_5b36f4:
cmp eax, -1
jne near ptr loc_5b37b5
loc_5b36fd:
mov esi, dword ptr [ecx + 4]
test esi, esi
jne short loc_5b370f
mov eax, edx
loc_5b3706:
cmp eax, -1
jne near ptr loc_5b37c8
loc_5b370f:
mov esi, dword ptr [ecx + 8]
test esi, esi
jne short loc_5b3722
lea eax, [edx + 1]
loc_5b3719:
cmp eax, -1
jne near ptr loc_5b37db
loc_5b3722:
mov esi, dword ptr [ecx + 0Ch]
test esi, esi
jne short loc_5b3735
lea eax, [edx + 2]
loc_5b372c:
cmp eax, -1
jne near ptr loc_5b37ee
loc_5b3735:
mov esi, dword ptr [ecx + 010h]
test esi, esi
jne short loc_5b3748
lea eax, [edx + 3]
loc_5b373f:
cmp eax, -1
jne near ptr loc_5b3801
loc_5b3748:
mov esi, dword ptr [ecx + 014h]
test esi, esi
jne short loc_5b375b
lea eax, [edx + 4]
loc_5b3752:
cmp eax, -1
jne near ptr loc_5b3814
loc_5b375b:
mov esi, dword ptr [ecx + 018h]
test esi, esi
jne short loc_5b376e
lea eax, [edx + 5]
loc_5b3765:
cmp eax, -1
jne near ptr loc_5b3827
loc_5b376e:
mov esi, dword ptr [ecx + 01Ch]
test esi, esi
jne short loc_5b3781
lea eax, [edx + 6]
loc_5b3778:
cmp eax, -1
jne near ptr loc_5b383a
loc_5b3781:
mov esi, dword ptr [ecx + 020h]
test esi, esi
jne near ptr loc_5b3844
lea eax, [edx + 7]
jmp near ptr loc_5b3844
loc_5b3794:
test esi, esi
je near ptr loc_5b36e3
or eax, 0FFFFFFFFh
jmp near ptr loc_5b36ec
loc_5b37a4:
cmp dword ptr [ecx], 0
je near ptr loc_5b36f4
or eax, 0FFFFFFFFh
jmp near ptr loc_5b36fd
loc_5b37b5:
mov esi, dword ptr [ecx + 4]
test esi, esi
je near ptr loc_5b3706
or eax, 0FFFFFFFFh
jmp near ptr loc_5b370f
loc_5b37c8:
mov esi, dword ptr [ecx + 8]
test esi, esi
je near ptr loc_5b3719
or eax, 0FFFFFFFFh
jmp near ptr loc_5b3722
loc_5b37db:
mov esi, dword ptr [ecx + 0Ch]
test esi, esi
je near ptr loc_5b372c
or eax, 0FFFFFFFFh
jmp near ptr loc_5b3735
loc_5b37ee:
mov esi, dword ptr [ecx + 010h]
test esi, esi
je near ptr loc_5b373f
or eax, 0FFFFFFFFh
jmp near ptr loc_5b3748
loc_5b3801:
mov esi, dword ptr [ecx + 014h]
test esi, esi
je near ptr loc_5b3752
or eax, 0FFFFFFFFh
jmp near ptr loc_5b375b
loc_5b3814:
mov esi, dword ptr [ecx + 018h]
test esi, esi
je near ptr loc_5b3765
or eax, 0FFFFFFFFh
jmp near ptr loc_5b376e
loc_5b3827:
mov esi, dword ptr [ecx + 01Ch]
test esi, esi
je near ptr loc_5b3778
or eax, 0FFFFFFFFh
jmp near ptr loc_5b3781
loc_5b383a:
mov esi, dword ptr [ecx + 020h]
test esi, esi
je short loc_5b3844
or eax, 0FFFFFFFFh
loc_5b3844:
add edx, 0Ah
lea esi, [edx - 2]
add ecx, 028h
cmp esi, 04E20h
jl near ptr loc_5b36d0
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
