.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aBkgd:byte
extern aChrm:byte
extern aGama:byte
extern aHist:byte
extern aIccp:byte
extern aIdat:byte
extern aIend:byte
extern aIhdr:byte
extern aMissingIhdrBef:byte
extern aMissingPlteBef:byte
extern aNotAPngFile:byte
extern aOffs:byte
extern aPcal:byte
extern aPhys:byte
extern aPlte:byte
extern aPngFileCorrupt:byte
extern aSbit:byte
extern aScal:byte
extern aSplt:byte
extern aSrgb:byte
extern aText_0:byte
extern aTime:byte
extern aTrns:byte
extern aZtxt:byte
extern sub_7d2ca0:near
extern sub_7d2e10:near
extern sub_7d3480:near
extern sub_7d34f0:near
extern sub_7da850:near
extern sub_7e19f0:near
extern sub_7e1a70:near
extern sub_7e1f70:near
extern sub_7e21f0:near
extern sub_7e2600:near
extern sub_7e2770:near
extern sub_7e2b20:near
extern sub_7e2ee0:near
extern sub_7e38a0:near
extern sub_7e3cf0:near
extern sub_7e41a0:near
extern sub_7e4500:near
extern sub_7e48e0:near
extern sub_7e4c40:near
extern sub_7e4f60:near
extern sub_7e5240:near
extern sub_7e5520:near
extern sub_7e5a10:near
extern sub_7e5e90:near
extern sub_7e61d0:near
extern sub_7e6370:near
extern sub_7e6560:near
public sub_7d3ab0
public loc_7d3b1a
public loc_7d3b1f
public loc_7d3b28
public loc_7d3b36
public loc_7d3b3c
public loc_7d3b7f
public loc_7d3b97
public loc_7d3bb8
public loc_7d3bdb
public loc_7d3c08
public loc_7d3c21
public loc_7d3c4d
public loc_7d3c65
public loc_7d3c7d
public loc_7d3c95
public loc_7d3cad
public loc_7d3cc5
public loc_7d3cdd
public loc_7d3cf5
public loc_7d3d0d
public loc_7d3d25
public loc_7d3d3d
public loc_7d3d55
public loc_7d3d6d
public loc_7d3d85
public loc_7d3d9d
public loc_7d3db5
public loc_7d3dc2
public loc_7d3de2
public loc_7d3df0
public loc_7d3e02
public loc_7d3e0b
public loc_7d3e19
.text segment byte public use32 'CODE'
sub_7d3ab0:
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov bl, byte ptr [esi + 012Ch]
cmp bl, 8
jae short loc_7d3b36
and ebx, 0FFh
mov edi, 8
sub edi, ebx
lea eax, [ebx + ebp*1 + 020h]
push edi
push eax
push esi
call near ptr sub_7da850
lea eax, [ebp + 020h]
push edi
push ebx
push eax
mov byte ptr [esi + 012Ch], 8
call near ptr sub_7d2ca0
add esp, 018h
test eax, eax
je short loc_7d3b28
cmp ebx, 4
jae short loc_7d3b1a
add edi, -4
lea eax, [ebp + 020h]
push edi
push ebx
push eax
call near ptr sub_7d2ca0
add esp, 0Ch
test eax, eax
je short loc_7d3b1a
push offset aNotAPngFile
jmp short loc_7d3b1f
loc_7d3b1a:
push offset aPngFileCorrupt
loc_7d3b1f:
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7d3b28:
cmp ebx, 3
jae short loc_7d3b36
mov eax, dword ptr [esi + 068h]
or ah, 010h
mov dword ptr [esi + 068h], eax
loc_7d3b36:
lea ebx, [esi + 011Ch]
loc_7d3b3c:
lea ecx, [esp + 014h]
push 4
push ecx
push esi
call near ptr sub_7da850
lea edx, [esp + 020h]
push edx
call near ptr sub_7e19f0
push esi
mov edi, eax
call near ptr sub_7d2e10
push 4
push ebx
push esi
call near ptr sub_7e1a70
mov ecx, dword ptr [ebx]
mov eax, offset aIhdr
add esp, 020h
cmp ecx, dword ptr [eax]
jne short loc_7d3b7f
push edi
push ebp
push esi
call near ptr sub_7e1f70
add esp, 0Ch
jmp short loc_7d3b3c
loc_7d3b7f:
mov eax, dword ptr [ebx]
mov edx, offset aIend
cmp eax, dword ptr [edx]
jne short loc_7d3b97
push edi
push ebp
push esi
call near ptr sub_7e2600
add esp, 0Ch
jmp short loc_7d3b3c
loc_7d3b97:
push ebx
push esi
call near ptr sub_7d3480
mov edx, dword ptr [ebx]
add esp, 8
test eax, eax
je short loc_7d3c08
mov ecx, offset aIdat
cmp edx, dword ptr [ecx]
jne short loc_7d3bb8
mov eax, dword ptr [esi + 068h]
or al, 4
mov dword ptr [esi + 068h], eax
loc_7d3bb8:
push edi
push ebp
push esi
call near ptr sub_7e6560
mov ecx, dword ptr [ebx]
mov eax, offset aPlte
add esp, 0Ch
cmp ecx, dword ptr [eax]
jne short loc_7d3bdb
mov eax, dword ptr [esi + 068h]
or al, 2
mov dword ptr [esi + 068h], eax
jmp near ptr loc_7d3b3c
loc_7d3bdb:
mov eax, dword ptr [ebx]
mov edx, offset aIdat
cmp eax, dword ptr [edx]
jne near ptr loc_7d3b3c
mov eax, dword ptr [esi + 068h]
test al, 1
jne near ptr loc_7d3dc2
push offset aMissingIhdrBef
push esi
call near ptr sub_7d34f0
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7d3c08:
mov ecx, offset aPlte
cmp edx, dword ptr [ecx]
jne short loc_7d3c21
push edi
push ebp
push esi
call near ptr sub_7e21f0
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3c21:
mov ecx, dword ptr [ebx]
mov eax, offset aIdat
cmp ecx, dword ptr [eax]
je near ptr loc_7d3de2
mov edx, offset aBkgd
mov eax, ecx
push edi
push ebp
mov ecx, dword ptr [edx]
push esi
cmp eax, ecx
jne short loc_7d3c4d
call near ptr sub_7e48e0
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3c4d:
mov edx, dword ptr [ebx]
mov ecx, offset aChrm
cmp edx, dword ptr [ecx]
jne short loc_7d3c65
call near ptr sub_7e2ee0
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3c65:
mov ecx, dword ptr [ebx]
mov eax, offset aGama
cmp ecx, dword ptr [eax]
jne short loc_7d3c7d
call near ptr sub_7e2770
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3c7d:
mov eax, dword ptr [ebx]
mov edx, offset aHist
cmp eax, dword ptr [edx]
jne short loc_7d3c95
call near ptr sub_7e4c40
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3c95:
mov edx, dword ptr [ebx]
mov ecx, offset aOffs
cmp edx, dword ptr [ecx]
jne short loc_7d3cad
call near ptr sub_7e5240
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3cad:
mov ecx, dword ptr [ebx]
mov eax, offset aPcal
cmp ecx, dword ptr [eax]
jne short loc_7d3cc5
call near ptr sub_7e5520
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3cc5:
mov eax, dword ptr [ebx]
mov edx, offset aScal
cmp eax, dword ptr [edx]
jne short loc_7d3cdd
call near ptr sub_7e5a10
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3cdd:
mov edx, dword ptr [ebx]
mov ecx, offset aPhys
cmp edx, dword ptr [ecx]
jne short loc_7d3cf5
call near ptr sub_7e4f60
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3cf5:
mov ecx, dword ptr [ebx]
mov eax, offset aSbit
cmp ecx, dword ptr [eax]
jne short loc_7d3d0d
call near ptr sub_7e2b20
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3d0d:
mov eax, dword ptr [ebx]
mov edx, offset aSrgb
cmp eax, dword ptr [edx]
jne short loc_7d3d25
call near ptr sub_7e38a0
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3d25:
mov edx, dword ptr [ebx]
mov ecx, offset aIccp
cmp edx, dword ptr [ecx]
jne short loc_7d3d3d
call near ptr sub_7e3cf0
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3d3d:
mov ecx, dword ptr [ebx]
mov eax, offset aSplt
cmp ecx, dword ptr [eax]
jne short loc_7d3d55
call near ptr sub_7e41a0
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3d55:
mov eax, dword ptr [ebx]
mov edx, offset aText_0
cmp eax, dword ptr [edx]
jne short loc_7d3d6d
call near ptr sub_7e61d0
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3d6d:
mov edx, dword ptr [ebx]
mov ecx, offset aTime
cmp edx, dword ptr [ecx]
jne short loc_7d3d85
call near ptr sub_7e5e90
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3d85:
mov ecx, dword ptr [ebx]
mov eax, offset aTrns
cmp ecx, dword ptr [eax]
jne short loc_7d3d9d
call near ptr sub_7e4500
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3d9d:
mov eax, dword ptr [ebx]
mov edx, offset aZtxt
cmp eax, dword ptr [edx]
jne short loc_7d3db5
call near ptr sub_7e6370
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3db5:
call near ptr sub_7e6560
add esp, 0Ch
jmp near ptr loc_7d3b3c
loc_7d3dc2:
cmp byte ptr [esi + 0126h], 3
jne short loc_7d3e19
test al, 2
jne short loc_7d3e19
push offset aMissingPlteBef
push esi
call near ptr sub_7d34f0
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7d3de2:
mov eax, dword ptr [esi + 068h]
test al, 1
jne short loc_7d3df0
push offset aMissingIhdrBef
jmp short loc_7d3e02
loc_7d3df0:
cmp byte ptr [esi + 0126h], 3
jne short loc_7d3e0b
test al, 2
jne short loc_7d3e0b
push offset aMissingPlteBef
loc_7d3e02:
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7d3e0b:
mov eax, dword ptr [esi + 068h]
mov dword ptr [esi + 010Ch], edi
or al, 4
mov dword ptr [esi + 068h], eax
loc_7d3e19:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h
.text ends
end
