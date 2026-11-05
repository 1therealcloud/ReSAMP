.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CPickups14GenerateNewOneE7CVectorjhjjbPc:near
extern aDFFF:byte
extern sscanf:near
public _ZN11CFileLoader10LoadPickupEPKc
public loc_5b4811
public loc_5b481b
public loc_5b4825
public loc_5b482f
public loc_5b4839
public loc_5b4843
public loc_5b484d
public loc_5b4857
public loc_5b4861
public loc_5b486b
public loc_5b4875
public loc_5b487f
public loc_5b4889
public loc_5b4893
public loc_5b489d
public loc_5b48a7
public loc_5b48b1
public loc_5b48bb
public loc_5b48c5
public loc_5b48cf
public loc_5b48d9
public loc_5b48e3
public loc_5b48ed
public loc_5b48f7
public loc_5b4901
public loc_5b490b
public loc_5b4915
public loc_5b491f
public loc_5b4926
public loc_5b492d
public loc_5b4934
public loc_5b493b
public loc_5b4942
public loc_5b4949
public loc_5b4950
public loc_5b4957
public loc_5b495e
public loc_5b4965
public loc_5b496c
public loc_5b4973
public loc_5b497a
public loc_5b4981
public loc_5b4988
public loc_5b498f
public loc_5b4996
public loc_5b499d
public loc_5b49a2
public loc_5b49ce
public loc_5b49d4
.text segment byte public use32 'CODE'
_ZN11CFileLoader10LoadPickupEPKc:
sub esp, 01Ch
lea eax, [esp + 8]
push eax
lea ecx, [esp + 8]
push ecx
mov ecx, dword ptr [esp + 028h]
lea edx, [esp + 8]
push edx
lea eax, [esp + 018h]
push eax
push offset aDFFF
push ecx
call near ptr sscanf
add esp, 018h
cmp eax, 4
db 0Fh,085h,0ECh,01h,00h,00h ; jne 0x5b49ce
mov eax, dword ptr [esp + 4]
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
mov ecx, dword ptr [esp + 8]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 0Ch]
add eax, -4
cmp eax, 033h
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 018h], ecx
db 0Fh,087h,0C4h,01h,00h,00h ; ja 0x5b49ce
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5b49d4]
dd offset loc_5b49d4
loc_5b4811:
mov eax, 014Bh
jmp near ptr loc_5b49a2
loc_5b481b:
mov eax, 014Eh
jmp near ptr loc_5b49a2
loc_5b4825:
mov eax, 014Fh
jmp near ptr loc_5b49a2
loc_5b482f:
mov eax, 014Dh
jmp near ptr loc_5b49a2
loc_5b4839:
mov eax, 0150h
jmp near ptr loc_5b49a2
loc_5b4843:
mov eax, 0151h
jmp near ptr loc_5b49a2
loc_5b484d:
mov eax, 0152h
jmp near ptr loc_5b49a2
loc_5b4857:
mov eax, 0153h
jmp near ptr loc_5b49a2
loc_5b4861:
mov eax, 0155h
jmp near ptr loc_5b49a2
loc_5b486b:
mov eax, 0158h
jmp near ptr loc_5b49a2
loc_5b4875:
mov eax, 0156h
jmp near ptr loc_5b49a2
loc_5b487f:
mov eax, 016Bh
jmp near ptr loc_5b49a2
loc_5b4889:
mov eax, 015Ah
jmp near ptr loc_5b49a2
loc_5b4893:
mov eax, 015Bh
jmp near ptr loc_5b49a2
loc_5b489d:
mov eax, 015Ch
jmp near ptr loc_5b49a2
loc_5b48a7:
mov eax, 015Dh
jmp near ptr loc_5b49a2
loc_5b48b1:
mov eax, 0174h
jmp near ptr loc_5b49a2
loc_5b48bb:
mov eax, 0160h
jmp near ptr loc_5b49a2
loc_5b48c5:
mov eax, 0161h
jmp near ptr loc_5b49a2
loc_5b48cf:
mov eax, 0163h
jmp near ptr loc_5b49a2
loc_5b48d9:
mov eax, 0164h
jmp near ptr loc_5b49a2
loc_5b48e3:
mov eax, 0165h
jmp near ptr loc_5b49a2
loc_5b48ed:
mov eax, 0166h
jmp near ptr loc_5b49a2
loc_5b48f7:
mov eax, 0169h
jmp near ptr loc_5b49a2
loc_5b4901:
mov eax, 0141h
jmp near ptr loc_5b49a2
loc_5b490b:
mov eax, 0142h
jmp near ptr loc_5b49a2
loc_5b4915:
mov eax, 0143h
jmp near ptr loc_5b49a2
loc_5b491f:
mov eax, 0144h
jmp short loc_5b49a2
loc_5b4926:
mov eax, 0145h
jmp short loc_5b49a2
loc_5b492d:
mov eax, 0146h
jmp short loc_5b49a2
loc_5b4934:
mov eax, 0147h
jmp short loc_5b49a2
loc_5b493b:
mov eax, 0148h
jmp short loc_5b49a2
loc_5b4942:
mov eax, 014Ah
jmp short loc_5b49a2
loc_5b4949:
mov eax, 0157h
jmp short loc_5b49a2
loc_5b4950:
mov eax, 016Ah
jmp short loc_5b49a2
loc_5b4957:
mov eax, 015Fh
jmp short loc_5b49a2
loc_5b495e:
mov eax, 0167h
jmp short loc_5b49a2
loc_5b4965:
mov eax, 0168h
jmp short loc_5b49a2
loc_5b496c:
mov eax, 016Ch
jmp short loc_5b49a2
loc_5b4973:
mov eax, 016Dh
jmp short loc_5b49a2
loc_5b497a:
mov eax, 016Eh
jmp short loc_5b49a2
loc_5b4981:
mov eax, 016Fh
jmp short loc_5b49a2
loc_5b4988:
mov eax, 0170h
jmp short loc_5b49a2
loc_5b498f:
mov eax, 0171h
jmp short loc_5b49a2
loc_5b4996:
mov eax, 0172h
jmp short loc_5b49a2
loc_5b499d:
mov eax, 0173h
loc_5b49a2:
mov ecx, dword ptr [esp + 014h]
push 0
push 0
push 0
push 0
push 2
push eax
mov eax, dword ptr [esp + 028h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
call near ptr _ZN8CPickups14GenerateNewOneE7CVectorjhjjbPc
add esp, 024h
loc_5b49ce:
add esp, 01Ch
ret
mov edi, edi
loc_5b49d4:
dd offset loc_5b4811
dd offset loc_5b481b
dd offset loc_5b4825
dd offset loc_5b49ce
dd offset loc_5b49ce
dd offset loc_5b482f
dd offset loc_5b4839
dd offset loc_5b4843
dd offset loc_5b484d
dd offset loc_5b4857
dd offset loc_5b4861
dd offset loc_5b486b
dd offset loc_5b4875
dd offset loc_5b487f
dd offset loc_5b4889
dd offset loc_5b4893
dd offset loc_5b489d
dd offset loc_5b48a7
dd offset loc_5b4957
dd offset loc_5b48b1
dd offset loc_5b48bb
dd offset loc_5b48c5
dd offset loc_5b48cf
dd offset loc_5b48d9
dd offset loc_5b48e3
dd offset loc_5b48ed
dd offset loc_5b49ce
dd offset loc_5b48f7
dd offset loc_5b4950
dd offset loc_5b4901
dd offset loc_5b490b
dd offset loc_5b4915
dd offset loc_5b491f
dd offset loc_5b4926
dd offset loc_5b492d
dd offset loc_5b4934
dd offset loc_5b493b
dd offset loc_5b4942
dd offset loc_5b49ce
dd offset loc_5b4949
dd offset loc_5b4950
dd offset loc_5b4957
dd offset loc_5b495e
dd offset loc_5b4965
dd offset loc_5b496c
dd offset loc_5b4973
dd offset loc_5b497a
dd offset loc_5b4981
dd offset loc_5b4988
dd offset loc_5b498f
dd offset loc_5b4996
dd offset loc_5b499d
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
